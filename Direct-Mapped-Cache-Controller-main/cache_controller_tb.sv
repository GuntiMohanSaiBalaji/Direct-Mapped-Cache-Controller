`timescale 1ns/1ps

// Functional simulation testbench for the Direct-Mapped Cache Controller.
// Compatible with Questa/ModelSim and Cadence simulators when SystemVerilog
// support is enabled. This testbench is for simulation only, NOT synthesis.

module cache_controller_tb;

    // ---------------------------------------------------------
    // Clock and CPU interface
    // ---------------------------------------------------------
    logic clk = 1'b0;
    logic reset_n;

    always #5 clk = ~clk;

    logic        req;
    logic        write;
    logic [15:0] addr;
    logic [31:0] wdata;
    logic        ready;
    logic [31:0] rdata;

    // ---------------------------------------------------------
    // Cache-to-memory interface
    // ---------------------------------------------------------
    logic        mem_req;
    logic        mem_write;
    logic [15:0] mem_addr;
    logic [31:0] mem_wdata;
    logic [31:0] mem_rdata;
    logic        mem_ready;

    // 64 KiB main memory, modeled as 16K 32-bit words.
    localparam integer MEM_WORDS = 16384;
    logic [31:0] main_memory [0:MEM_WORDS-1];

    // Memory-agent bookkeeping
    logic        mem_active;
    logic        saved_mem_write;
    logic [15:0] saved_mem_addr;
    logic [31:0] saved_mem_wdata;
    integer      mem_delay;
    integer      mem_command_count;

    // Test counters
    integer errors;
    integer cpu_transaction_count;
    integer memory_read_count;
    integer memory_write_count;
    integer i;
    integer k;
    integer reads_before;
    integer writes_before;
    logic [15:0] random_addr;
    logic [31:0] random_data;

    // ---------------------------------------------------------
    // DUT
    // ---------------------------------------------------------
    cache_controller dut (
        .clk       (clk),
        .reset_n   (reset_n),
        .req       (req),
        .write     (write),
        .addr      (addr),
        .wdata     (wdata),
        .ready     (ready),
        .rdata     (rdata),
        .mem_req   (mem_req),
        .mem_write (mem_write),
        .mem_addr  (mem_addr),
        .mem_wdata (mem_wdata),
        .mem_rdata (mem_rdata),
        .mem_ready (mem_ready)
    );

    // ---------------------------------------------------------
    // Initialize testbench and main memory
    // ---------------------------------------------------------
    initial begin
        reset_n = 1'b0;
        req = 1'b0;
        write = 1'b0;
        addr = 16'b0;
        wdata = 32'b0;

        mem_rdata = 32'b0;
        mem_ready = 1'b0;
        mem_active = 1'b0;
        saved_mem_write = 1'b0;
        saved_mem_addr = 16'b0;
        saved_mem_wdata = 32'b0;
        mem_delay = 0;
        mem_command_count = 0;

        errors = 0;
        cpu_transaction_count = 0;
        memory_read_count = 0;
        memory_write_count = 0;

        // Deterministic initial data throughout main memory.
        for (i = 0; i < MEM_WORDS; i = i + 1)
            main_memory[i] = 32'hC0010000 ^ (i * 32'h10204081);

        // Known data for the first four-word refill.
        main_memory[16'h1000 >> 2] = 32'hAAAA0001;
        main_memory[16'h1004 >> 2] = 32'hAAAA0002;
        main_memory[16'h1008 >> 2] = 32'hAAAA0003;
        main_memory[16'h100C >> 2] = 32'hAAAA0004;
    end

    // ---------------------------------------------------------
    // Main-memory model
    //
    // A request is accepted once, then completed after a
    // deterministic 0-to-3-cycle delay. mem_ready is a one-cycle
    // completion pulse. Addresses are byte addresses.
    // ---------------------------------------------------------
    always @(negedge clk) begin
        if (!reset_n) begin
            mem_ready <= 1'b0;
            mem_rdata <= 32'b0;
            mem_active <= 1'b0;
            mem_delay <= 0;
        end
        else if (mem_ready) begin
            mem_ready <= 1'b0;
        end
        else if (mem_active) begin
            if (mem_delay > 0) begin
                mem_delay <= mem_delay - 1;
            end
            else begin
                if (saved_mem_write) begin
                    main_memory[saved_mem_addr[15:2]] <= saved_mem_wdata;
                    memory_write_count <= memory_write_count + 1;
                end
                else begin
                    mem_rdata <= main_memory[saved_mem_addr[15:2]];
                    memory_read_count <= memory_read_count + 1;
                end

                mem_ready <= 1'b1;
                mem_active <= 1'b0;
            end
        end
        else if (mem_req) begin
            // Capture the command exactly once.
            mem_active <= 1'b1;
            saved_mem_addr <= mem_addr;
            saved_mem_write <= mem_write;
            saved_mem_wdata <= mem_wdata;
            mem_delay <= mem_command_count % 4;
            mem_command_count <= mem_command_count + 1;
        end
    end

    // ---------------------------------------------------------
    // CPU transaction task
    // Holds a request until the DUT asserts ready.
    // Read data is compared with the expected main-memory value.
    // ---------------------------------------------------------
    task automatic cpu_access(
        input logic        is_write,
        input logic [15:0] byte_address,
        input logic [31:0] write_data,
        input logic        check_read
    );
        integer wait_cycles;
        logic [31:0] expected_data;
        begin
            if (byte_address[1:0] != 2'b00) begin
                $display("FAIL: Unaligned 32-bit access at %h", byte_address);
                errors = errors + 1;
            end

            expected_data = main_memory[byte_address[15:2]];

            // Drive inputs on the falling edge to avoid a race with the DUT.
            @(negedge clk);
            req = 1'b1;
            write = is_write;
            addr = byte_address;
            wdata = write_data;

            wait_cycles = 0;
            while ((ready !== 1'b1) && (wait_cycles < 200)) begin
                @(posedge clk);
                #1;
                wait_cycles = wait_cycles + 1;
            end

            if (ready !== 1'b1) begin
                $display("FAIL: CPU timeout write=%0b address=%h",
                         is_write, byte_address);
                errors = errors + 1;
            end
            else if (!is_write && check_read) begin
                if (rdata !== expected_data) begin
                    $display("FAIL: READ address=%h expected=%h actual=%h",
                             byte_address, expected_data, rdata);
                    errors = errors + 1;
                end
                else begin
                    $display("PASS: READ address=%h data=%h",
                             byte_address, rdata);
                end
            end
            else if (is_write && ready === 1'b1) begin
                $display("INFO: WRITE completed address=%h data=%h",
                         byte_address, write_data);
            end

            // Deassert request before starting the next transaction.
            @(negedge clk);
            req = 1'b0;
            write = 1'b0;
            cpu_transaction_count = cpu_transaction_count + 1;
        end
    endtask

    task automatic read_word(input logic [15:0] byte_address);
        begin
            cpu_access(1'b0, byte_address, 32'b0, 1'b1);
        end
    endtask

    task automatic write_word(
        input logic [15:0] byte_address,
        input logic [31:0] write_data
    );
        begin
            cpu_access(1'b1, byte_address, write_data, 1'b0);
        end
    endtask

    task automatic check_memory(
        input logic [15:0] byte_address,
        input logic [31:0] expected
    );
        begin
            if (main_memory[byte_address[15:2]] !== expected) begin
                $display("FAIL: MEMORY address=%h expected=%h actual=%h",
                         byte_address, expected,
                         main_memory[byte_address[15:2]]);
                errors = errors + 1;
            end
            else begin
                $display("PASS: MEMORY address=%h data=%h",
                         byte_address, expected);
            end
        end
    endtask

    // ---------------------------------------------------------
    // Test sequence
    // ---------------------------------------------------------
    initial begin
        $dumpfile("cache_controller.vcd");
        $dumpvars(0, cache_controller_tb);

        // Apply reset and allow the DUT to initialize.
        repeat (4) @(negedge clk);
        reset_n = 1'b1;
        repeat (2) @(negedge clk);

        // TEST 1: Cold read miss must fetch four words.
        $display("\nTEST 1: Cold read miss and four-word refill");
        reads_before = memory_read_count;
        read_word(16'h1000);
        if ((memory_read_count - reads_before) != 4) begin
            $display("FAIL: Expected 4 refill reads, observed %0d",
                     memory_read_count - reads_before);
            errors = errors + 1;
        end

        // TEST 2: Re-reading a cached address must be a hit.
        $display("\nTEST 2: Read hit must not access main memory");
        reads_before = memory_read_count;
        read_word(16'h1000);
        if (memory_read_count != reads_before) begin
            $display("FAIL: Read hit caused memory reads");
            errors = errors + 1;
        end

        // TEST 3: Check all four words in the cache line.
        $display("\nTEST 3: Read all word offsets in a cache line");
        read_word(16'h1004);
        read_word(16'h1008);
        read_word(16'h100C);
        reads_before = memory_read_count;
        read_word(16'h1008);
        if (memory_read_count != reads_before) begin
            $display("FAIL: Cached word caused memory traffic");
            errors = errors + 1;
        end

        // TEST 4: 0x0000 and 0x1800 have the same index but different tags.
        $display("\nTEST 4: Conflict miss and cache-line replacement");
        read_word(16'h1800);
        reads_before = memory_read_count;
        read_word(16'h1000);
        if ((memory_read_count - reads_before) != 4) begin
            $display("FAIL: Conflict miss did not fetch four words");
            errors = errors + 1;
        end

        // TEST 5: Write hit must update memory and the cached word.
        $display("\nTEST 5: Write hit and read-after-write");
        read_word(16'h1024);
        writes_before = memory_write_count;
        write_word(16'h1024, 32'hDEADBEEF);
        check_memory(16'h1024, 32'hDEADBEEF);
        if (memory_write_count != (writes_before + 1)) begin
            $display("FAIL: Write hit did not generate exactly one memory write");
            errors = errors + 1;
        end

        reads_before = memory_read_count;
        read_word(16'h1024);
        if (memory_read_count != reads_before) begin
            $display("FAIL: Read-after-write was not a cache hit");
            errors = errors + 1;
        end

        // TEST 6: Write miss must write memory without allocating a line.
        $display("\nTEST 6: Write miss and no-write-allocate policy");
        writes_before = memory_write_count;
        write_word(16'h5234, 32'h13579BDF);
        check_memory(16'h5234, 32'h13579BDF);
        if (memory_write_count != (writes_before + 1)) begin
            $display("FAIL: Write miss did not generate exactly one memory write");
            errors = errors + 1;
        end

        // Since this line was not allocated by the write miss, the next read
        // must cause a four-word refill.
        reads_before = memory_read_count;
        read_word(16'h5234);
        if ((memory_read_count - reads_before) != 4) begin
            $display("FAIL: Expected 4 reads after write miss; observed %0d",
                     memory_read_count - reads_before);
            errors = errors + 1;
        end

        // TEST 7: First and last aligned words in the address space.
        $display("\nTEST 7: Address-boundary accesses");
        read_word(16'h0000);
        read_word(16'h07FC);
        read_word(16'hFFFC);

        // TEST 8: Reset must invalidate cache lines.
        $display("\nTEST 8: Reset invalidates cached lines");
        @(negedge clk);
        reset_n = 1'b0;
        req = 1'b0;
        write = 1'b0;
        repeat (3) @(negedge clk);
        reset_n = 1'b1;
        repeat (2) @(negedge clk);

        reads_before = memory_read_count;
        read_word(16'h1000);
        if ((memory_read_count - reads_before) != 4) begin
            $display("FAIL: Read after reset did not cause a four-word refill");
            errors = errors + 1;
        end

        // TEST 9: Reproducible stress sequence over aligned word addresses.
        // This is randomized stimulus, not a class-based constrained-random
        // verification environment.
        $display("\nTEST 9: Mixed aligned read/write stress");
        for (k = 0; k < 100; k = k + 1) begin
            // Deterministic address/data pattern keeps runs reproducible.
            random_addr = ((k * 613) % MEM_WORDS) << 2;
            random_data = 32'h5A000000 ^ (k * 32'h01020305);

            if ((k % 3) == 0)
                write_word(random_addr, random_data);
            else
                read_word(random_addr);
        end

        repeat (5) @(negedge clk);

        $display("\n============================================");
        $display("CPU transactions : %0d", cpu_transaction_count);
        $display("Memory word reads: %0d", memory_read_count);
        $display("Memory writes    : %0d", memory_write_count);
        $display("Detected errors  : %0d", errors);
        $display("============================================");

        if (errors == 0) begin
            $display("PASS: All implemented functional checks passed.");
            $finish;
        end
        else begin
            $fatal(1, "FAIL: %0d error(s) detected.", errors);
        end
    end

    // Protocol monitor: command information must remain stable until the
    // accepted memory transaction completes.
    always @(negedge clk) begin
        if (reset_n && mem_active && !mem_ready) begin
            if ((mem_req !== 1'b1) ||
                (mem_addr !== saved_mem_addr) ||
                (mem_write !== saved_mem_write) ||
                (saved_mem_write && (mem_wdata !== saved_mem_wdata))) begin
                $display("FAIL: Memory command changed before completion");
                errors = errors + 1;
            end
        end
    end

endmodule

