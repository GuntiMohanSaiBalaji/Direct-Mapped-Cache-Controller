`timescale 1ns/1ps
module cache_controller (
    input  logic        clk,
    input  logic        reset_n,

    // CPU interface
    input  logic        req,
    input  logic        write,
    input  logic [15:0] addr,
    input  logic [31:0] wdata,

    output logic        ready,
    output logic [31:0] rdata,

    // Memory interface
    output logic        mem_req,
    output logic        mem_write,
    output logic [15:0] mem_addr,
    output logic [31:0] mem_wdata,

    input  logic [31:0] mem_rdata,
    input  logic        mem_ready
);

    //==========================================================
    // Cache storage
    //==========================================================

    logic        valid_array [128];
    logic [4:0]  tag_array   [128];
    logic [31:0] data_array  [128][4];


    //==========================================================
    // Request registers
    //==========================================================

    logic [15:0] req_addr;
    logic        req_write;
    logic [31:0] req_wdata;


    //==========================================================
    // Decoded registered request
    //==========================================================

    logic [4:0] req_tag;
    logic [6:0] req_index;
    logic [1:0] req_word_offset;

    assign req_tag         = req_addr[15:11];
    assign req_index       = req_addr[10:4];
    assign req_word_offset = req_addr[3:2];


    //==========================================================
    // Hit / Miss
    //==========================================================

    logic hit;
    logic miss;

    assign hit = valid_array[req_index] &&
                 (tag_array[req_index] == req_tag);

    assign miss = !hit;


    //==========================================================
    // Refill control
    //==========================================================

    logic [1:0] refill_count;


    //==========================================================
    // Write transaction status
    //==========================================================

    logic write_hit;


    //==========================================================
    // FSM
    //==========================================================

    typedef enum logic [2:0] {
        IDLE,
        LOOKUP,
        WRITE,
        REFILL,
        RESPOND
    } state_t;

    state_t state, next_state;


    //==========================================================
    // Sequential logic
    //==========================================================

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            state        <= IDLE;

            req_addr     <= 16'b0;
            req_write    <= 1'b0;
            req_wdata    <= 32'b0;

            refill_count <= 2'b0;
            write_hit    <= 1'b0;

            for (int i = 0; i < 128; i++) begin
                valid_array[i] <= 1'b0;
            end
        end
        else begin
            // State update
            state <= next_state;

            // Capture a new CPU transaction
            if (state == IDLE && req) begin
                req_addr  <= addr;
                req_write <= write;
                req_wdata <= wdata;
            end

            // Start a new refill
            if (state == LOOKUP && !req_write && miss) begin
                refill_count <= 2'd0;
            end

            // Remember whether the write was a hit
            if (state == LOOKUP && req_write) begin
                write_hit <= hit;
            end

            //==================================================
            // Refill
            //==================================================
            if (state == REFILL && mem_ready) begin
                data_array[req_index][refill_count] <= mem_rdata;

                if (refill_count != 2'd3) begin
                    refill_count <= refill_count + 1'b1;
                end
                else begin
                    tag_array[req_index]   <= req_tag;
                    valid_array[req_index] <= 1'b1;
                end
            end

            //==================================================
            // Write-through cache update
            //==================================================
            if (state == WRITE && mem_ready && write_hit) begin
                data_array[req_index][req_word_offset] <= req_wdata;
            end
        end
    end


    //==========================================================
    // FSM next-state logic
    //==========================================================

    always_comb begin
        next_state = state;

        case (state)
            IDLE: begin
                if (req)
                    next_state = LOOKUP;
            end

            LOOKUP: begin
                if (hit) begin
                    if (req_write)
                        next_state = WRITE;      // Write Hit
                    else
                        next_state = RESPOND;    // Read Hit
                end
                else begin
                    if (req_write)
                        next_state = WRITE;      // Write Miss
                    else
                        next_state = REFILL;    // Read Miss
                end
            end

            WRITE: begin
                if (mem_ready)
                    next_state = RESPOND;
            end

            REFILL: begin
                if (mem_ready) begin
                    if (refill_count != 2'd3)
                        next_state = REFILL;
                    else
                        next_state = RESPOND;
                end
            end

            RESPOND: begin
                next_state = IDLE;
            end

            default: begin
                next_state = IDLE;
            end
        endcase
    end


    //==========================================================
    // Memory control logic
    //==========================================================

    always_comb begin
        mem_req   = 1'b0;
        mem_write = 1'b0;
        mem_addr  = 16'b0;
        mem_wdata = 32'b0;

        case (state)
            REFILL: begin
                mem_req   = 1'b1;
                mem_write = 1'b0;
                mem_addr  = {req_addr[15:4], 4'b0000} + (refill_count * 16'd4);
            end

            WRITE: begin
                mem_req   = 1'b1;
                mem_write = 1'b1;
                mem_addr  = req_addr;
                mem_wdata = req_wdata;
            end

            default: begin
                mem_req   = 1'b0;
            end
        endcase
    end


    //==========================================================
    // CPU response logic
    //==========================================================

    always_comb begin
        ready = 1'b0;
        rdata = 32'b0;

        case (state)
            RESPOND: begin
                ready = 1'b1;
                if (!req_write)
                    rdata = data_array[req_index][req_word_offset];
            end

            default: begin
                ready = 1'b0;
                rdata = 32'b0;
            end
        endcase
    end

endmodule
