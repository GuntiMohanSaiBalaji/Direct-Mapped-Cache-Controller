#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Sun Oct 11 02:55:37 2026                
#                                                     
#######################################################

#@(#)CDS: Innovus v21.15-s110_1 (64bit) 09/23/2022 13:08 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 21.15-s110_1 NR220912-2004/21_15-UB (database version 18.20.592) {superthreading v2.17}
#@(#)CDS: AAE 21.15-s039 (64bit) 09/23/2022 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 21.15-s038_1 () Sep 20 2022 11:42:13 ( )
#@(#)CDS: SYNTECH 21.15-s012_1 () Sep  5 2022 10:25:51 ( )
#@(#)CDS: CPE v21.15-s076
#@(#)CDS: IQuantus/TQuantus 21.1.1-s867 (64bit) Sun Jun 26 22:12:54 PDT 2022 (Linux 3.10.0-693.el7.x86_64)

set_global _enable_mmmc_by_default_flow      $CTE::mmmc_default
suppressMessage ENCEXT-2799
win
set init_gnd_net VSS
set init_lef_file {../../Cadence/FOUNDRY/digital/90nm/dig/lef/gsclib090_translated.lef ../../Cadence/FOUNDRY/digital/90nm/dig/lef/gsclib090_translated_ref.lef}
set init_design_settop 0
set init_verilog cache_controller_netlist.sv
set init_mmmc_file cc.view
set init_pwr_net VDD
init_design
getIoFlowFlag
setIoFlowFlag 0
floorPlan -coreMarginsBy die -site gsclib090site -r 1 0.7 10 10 10 10
uiSetTool select
getIoFlowFlag
fit
setIoFlowFlag 0
floorPlan -site gsclib090site -r 0.997669773635 0.699881 10.15 10.15 10.15 10.15
uiSetTool select
getIoFlowFlag
fit
assignIoPins
redraw
set sprCreateIeRingOffset 1.0
set sprCreateIeRingThreshold 1.0
set sprCreateIeRingJogDistance 1.0
set sprCreateIeRingLayers {}
set sprCreateIeRingOffset 1.0
set sprCreateIeRingThreshold 1.0
set sprCreateIeRingJogDistance 1.0
set sprCreateIeRingLayers {}
set sprCreateIeStripeWidth 10.0
set sprCreateIeStripeThreshold 1.0
set sprCreateIeStripeWidth 10.0
set sprCreateIeStripeThreshold 1.0
set sprCreateIeRingOffset 1.0
set sprCreateIeRingThreshold 1.0
set sprCreateIeRingJogDistance 1.0
set sprCreateIeRingLayers {}
set sprCreateIeStripeWidth 10.0
set sprCreateIeStripeThreshold 1.0
setAddRingMode -ring_target default -extend_over_row 0 -ignore_rows 0 -avoid_short 0 -skip_crossing_trunks none -stacked_via_top_layer Metal9 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size 1 -orthogonal_only true -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape }
addRing -nets {VDD VSS} -type core_rings -follow core -layer {top Metal9 bottom Metal9 left Metal8 right Metal8} -width {top 1.8 bottom 1.8 left 1.8 right 1.8} -spacing {top 0.5 bottom 0.5 left 0.5 right 0.5} -offset {top 1.8 bottom 1.8 left 1.8 right 1.8} -center 1 -threshold 0 -jog_distance 0 -snap_wire_center_to_grid None
setAddRingMode -ring_target default -extend_over_row 0 -ignore_rows 0 -avoid_short 0 -skip_crossing_trunks none -stacked_via_top_layer Metal9 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size 1 -orthogonal_only true -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape }
addRing -nets {VDD VSS} -type core_rings -follow core -layer {top Metal9 bottom Metal9 left Metal8 right Metal8} -width {top 1.8 bottom 1.8 left 1.8 right 1.8} -spacing {top 0.5 bottom 0.5 left 0.5 right 0.5} -offset {top 1.8 bottom 1.8 left 1.8 right 1.8} -center 1 -threshold 0 -jog_distance 0 -snap_wire_center_to_grid None
set sprCreateIeRingOffset 1.0
set sprCreateIeRingThreshold 1.0
set sprCreateIeRingJogDistance 1.0
set sprCreateIeRingLayers {}
set sprCreateIeRingOffset 1.0
set sprCreateIeRingThreshold 1.0
set sprCreateIeRingJogDistance 1.0
set sprCreateIeRingLayers {}
set sprCreateIeStripeWidth 10.0
set sprCreateIeStripeThreshold 1.0
set sprCreateIeStripeWidth 10.0
set sprCreateIeStripeThreshold 1.0
set sprCreateIeRingOffset 1.0
set sprCreateIeRingThreshold 1.0
set sprCreateIeRingJogDistance 1.0
set sprCreateIeRingLayers {}
set sprCreateIeStripeWidth 10.0
set sprCreateIeStripeThreshold 1.0
setAddStripeMode -ignore_block_check false -break_at none -route_over_rows_only false -rows_without_stripes_only false -extend_to_closest_target none -stop_at_last_wire_for_area false -partial_set_thru_domain false -ignore_nondefault_domains false -trim_antenna_back_to_shape none -spacing_type edge_to_edge -spacing_from_block 0 -stripe_min_length stripe_width -stacked_via_top_layer Metal9 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size false -split_vias false -orthogonal_only true -allow_jog { padcore_ring  block_ring } -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape   }
addStripe -nets {VDD VSS} -layer Metal9 -direction horizontal -width 1.8 -spacing 0.5 -set_to_set_distance 100 -start_from bottom -switch_layer_over_obs false -max_same_layer_jog_length 2 -padcore_ring_top_layer_limit Metal9 -padcore_ring_bottom_layer_limit Metal1 -block_ring_top_layer_limit Metal9 -block_ring_bottom_layer_limit Metal1 -use_wire_group 0 -snap_wire_center_to_grid None
setAddStripeMode -ignore_block_check false -break_at none -route_over_rows_only false -rows_without_stripes_only false -extend_to_closest_target none -stop_at_last_wire_for_area false -partial_set_thru_domain false -ignore_nondefault_domains false -trim_antenna_back_to_shape none -spacing_type edge_to_edge -spacing_from_block 0 -stripe_min_length stripe_width -stacked_via_top_layer Metal9 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size false -split_vias false -orthogonal_only true -allow_jog { padcore_ring  block_ring } -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape   }
addStripe -nets {VDD VSS} -layer Metal9 -direction horizontal -width 1.8 -spacing 0.5 -set_to_set_distance 100 -start_from bottom -switch_layer_over_obs false -max_same_layer_jog_length 2 -padcore_ring_top_layer_limit Metal9 -padcore_ring_bottom_layer_limit Metal1 -block_ring_top_layer_limit Metal9 -block_ring_bottom_layer_limit Metal1 -use_wire_group 0 -snap_wire_center_to_grid None
setAddStripeMode -ignore_block_check false -break_at none -route_over_rows_only false -rows_without_stripes_only false -extend_to_closest_target none -stop_at_last_wire_for_area false -partial_set_thru_domain false -ignore_nondefault_domains false -trim_antenna_back_to_shape none -spacing_type edge_to_edge -spacing_from_block 0 -stripe_min_length stripe_width -stacked_via_top_layer Metal9 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size false -split_vias false -orthogonal_only true -allow_jog { padcore_ring  block_ring } -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape   }
addStripe -nets {VDD VSS} -layer Metal8 -direction vertical -width 1.8 -spacing 0.5 -set_to_set_distance 100 -start_from left -switch_layer_over_obs false -max_same_layer_jog_length 2 -padcore_ring_top_layer_limit Metal9 -padcore_ring_bottom_layer_limit Metal1 -block_ring_top_layer_limit Metal9 -block_ring_bottom_layer_limit Metal1 -use_wire_group 0 -snap_wire_center_to_grid None
setAddStripeMode -ignore_block_check false -break_at none -route_over_rows_only false -rows_without_stripes_only false -extend_to_closest_target none -stop_at_last_wire_for_area false -partial_set_thru_domain false -ignore_nondefault_domains false -trim_antenna_back_to_shape none -spacing_type edge_to_edge -spacing_from_block 0 -stripe_min_length stripe_width -stacked_via_top_layer Metal9 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size false -split_vias false -orthogonal_only true -allow_jog { padcore_ring  block_ring } -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape   }
addStripe -nets {VDD VSS} -layer Metal8 -direction vertical -width 1.8 -spacing 0.5 -set_to_set_distance 100 -start_from left -switch_layer_over_obs false -max_same_layer_jog_length 2 -padcore_ring_top_layer_limit Metal9 -padcore_ring_bottom_layer_limit Metal1 -block_ring_top_layer_limit Metal9 -block_ring_bottom_layer_limit Metal1 -use_wire_group 0 -snap_wire_center_to_grid None
setSrouteMode -viaConnectToShape { stripe }
sroute -connect { corePin } -layerChangeRange { Metal6(6) Metal7(7) } -blockPinTarget { nearestTarget } -corePinTarget { firstAfterRowEnd } -allowJogging 1 -crossoverViaLayerRange { Metal6(6) Metal7(7) } -allowLayerChange 1 -targetViaLayerRange { Metal6(6) Metal7(7) }
setSrouteMode -viaConnectToShape { stripe }
sroute -connect { corePin } -layerChangeRange { Metal6(6) Metal7(7) } -blockPinTarget { nearestTarget } -corePinTarget { firstAfterRowEnd } -allowJogging 1 -crossoverViaLayerRange { Metal6(6) Metal7(7) } -allowLayerChange 1 -targetViaLayerRange { Metal6(6) Metal7(7) }
zoomBox -344.20250 33.73550 1370.87400 862.91250
zoomBox -159.33950 100.10050 1298.47550 804.90100
zoomBox -2.20600 156.51100 1236.93700 755.59150
zoomBox 341.38600 279.85850 1102.37500 647.76900
zoomBox 645.58500 389.06450 983.24100 552.30900
zoomBox 761.56200 430.70000 937.82050 515.91450
zoomBox 779.84500 437.59950 929.66450 510.03200
zoomBox 795.38500 443.46450 922.73200 505.03200
zoomBox 808.59450 448.44950 916.83950 500.78200
zoomBox 779.61950 437.59950 929.43950 510.03200
zoomBox 684.00750 401.79600 971.01750 540.55500
zoomBox 433.22350 307.88750 1080.07250 620.61550
zoomBox 260.07450 243.05000 1155.36750 675.89150
zoomBox 149.96400 201.81800 1203.25000 711.04350
zoomBox -131.98050 96.24100 1325.85550 801.05150
zoomBox -311.27700 29.10150 1403.82400 858.29050
zoomBox -522.21450 -49.88600 1495.55150 925.63050
zoomBox -770.37600 -142.81300 1603.46650 1004.85350
fit
setRouteMode -earlyGlobalHonorMsvRouteConstraint false -earlyGlobalRoutePartitionPinGuide true
setEndCapMode -reset
setEndCapMode -boundary_tap false
setNanoRouteMode -quiet -droutePostRouteSpreadWire 1
setNanoRouteMode -quiet -droutePostRouteWidenWireRule LEFDefaultRouteSpec_gpdk090
setNanoRouteMode -quiet -timingEngine {}
setUsefulSkewMode -noBoundary false -maxAllowedDelay 1
setPlaceMode -reset
setPlaceMode -congEffort auto -timingDriven 1 -clkGateAware 1 -powerDriven 0 -ignoreScan 1 -reorderScan 1 -ignoreSpare 0 -placeIOPins 1 -moduleAwareSpare 0 -preserveRouting 1 -rmAffectedRouting 0 -checkRoute 0 -swapEEQ 0
setPlaceMode -fp false
place_design
zoomBox 0.36650 136.37850 1239.50950 735.45900
zoomBox 255.10950 214.74500 1150.39050 647.58100
zoomBox 568.35850 311.50050 1035.70250 537.44450
zoomBox 619.65900 327.35000 1016.90200 519.40250
zoomBox 779.81800 377.57900 956.07750 462.79400
zoomBox 798.33900 383.65200 948.16000 456.08500
zoomBox 814.08250 388.81400 941.43050 450.38200
zoomBox 848.50700 400.10100 926.71550 437.91200
zoomBox 856.72500 402.79550 923.20250 434.93500
zoomBox 877.40000 417.13850 906.89650 431.39900
zoomBox 886.62850 423.50100 899.71750 429.82900
zoomBox 890.90700 426.67650 896.71500 429.48450
zoomBox 892.24600 427.62500 895.81300 429.34950
zoomBox 892.56550 427.85150 895.59800 429.31750
zoomBox 892.84300 428.03600 895.42050 429.28200
zoomBox 893.07800 428.19250 895.26950 429.25200
zoomBox 893.27800 428.32550 895.14150 429.22650
zoomBox 893.44850 428.43850 895.03250 429.20450
zoomBox 893.59300 428.53500 894.93950 429.18600
zoomBox 893.71600 428.61650 894.86050 429.17000
zoomBox 893.90900 428.74500 894.73650 429.14500
zoomBox 893.98450 428.79550 894.68800 429.13550
zoomBox 892.98450 428.25250 895.17950 429.31350
zoomBox 889.05200 426.11550 897.11150 430.01200
zoomBox 882.27550 422.43250 900.44150 431.21500
zoomBox 856.45900 408.40100 913.12950 435.79900
zoomBox 821.54100 389.30350 930.10450 441.79000
zoomBox 832.68250 397.63650 911.11950 435.55800
zoomBox 837.03300 400.89100 903.70500 433.12450
zoomBox 850.76450 411.14950 880.34850 425.45250
zoomBox 827.42250 393.80400 919.71250 438.42300
zoomBox 784.35200 361.79750 992.35300 462.35850
zoomBox 770.68950 351.64450 1015.39650 469.95150
zoomBox 713.45750 309.11300 1111.92350 501.75700
zoomBox 687.28350 289.66250 1156.06750 516.30250
zoomBox 577.64400 208.18650 1340.98200 577.23250
fit
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -preCTS -pathReports -drvReports -slackReports -numPaths 50 -prefix cache_controller_preCTS -outDir timingReports
report_area
report_power
setOptMode -fixCap true -fixTran true -fixFanoutLoad false
optDesign -preCTS
getCTSMode -engine -quiet
create_ccopt_clock_tree_spec
ctd_win -side none -id ctd_window
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postCTS -pathReports -drvReports -slackReports -numPaths 50 -prefix cache_controller_postCTS -outDir timingReports
getCTSMode -engine -quiet
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postCTS -hold -pathReports -slackReports -numPaths 50 -prefix cache_controller_postCTS -outDir timingReports
setOptMode -fixCap true -fixTran true -fixFanoutLoad false
optDesign -postCTS
optDesign -postCTS -hold
setOptMode -fixCap true -fixTran true -fixFanoutLoad false
optDesign -postCTS
optDesign -postCTS -hold
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postCTS -hold -pathReports -slackReports -numPaths 50 -prefix cache_controller_postCTS -outDir timingReports
getCTSMode -engine -quiet
redraw
setNanoRouteMode -quiet -routeWithTimingDriven 1
setNanoRouteMode -quiet -routeWithSiDriven 1
setNanoRouteMode -quiet -routeTopRoutingLayer 9
setNanoRouteMode -quiet -routeBottomRoutingLayer 1
setNanoRouteMode -quiet -drouteEndIteration 1
setNanoRouteMode -quiet -routeWithTimingDriven true
setNanoRouteMode -quiet -routeWithSiDriven true
routeDesign -globalDetail
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postRoute -pathReports -drvReports -slackReports -numPaths 50 -prefix cache_controller_postRoute -outDir timingReports
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postCTS -pathReports -slackReports -numPaths 50 -prefix cache_controller_postCTS -outDir timingReports
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postRoute -pathReports -slackReports -numPaths 50 -prefix cache_controller_postRoute -outDir timingReports
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postRoute -pathReports -slackReports -numPaths 50 -prefix cache_controller_postRoute -outDir timingReports
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postRoute -pathReports -slackReports -numPaths 50 -prefix cache_controller_postRoute -outDir timingReports
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postRoute -pathReports -slackReports -numPaths 50 -prefix cache_controller_postRoute -outDir timingReports
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postRoute -pathReports -slackReports -numPaths 50 -prefix cache_controller_postRoute -outDir timingReports
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postRoute -pathReports -slackReports -numPaths 50 -prefix cache_controller_postRoute -outDir timingReports
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -preCTS -pathReports -drvReports -slackReports -numPaths 50 -prefix cache_controller_preCTS -outDir timingReports
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postRoute -pathReports -drvReports -slackReports -numPaths 50 -prefix cache_controller_postRoute -outDir timingReports1
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postRoute -pathReports -drvReports -slackReports -numPaths 50 -prefix cache_controller_postRoute -outDir timingReports1
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -preCTS -pathReports -drvReports -slackReports -numPaths 50 -prefix cache_controller_preCTS -outDir timingReports1
setAnalysisMode -analysisType onChipVariation
setAnalysisMode -cppr both
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postRoute -pathReports -drvReports -slackReports -numPaths 50 -prefix cache_controller_postRoute -outDir timingReports1
zoomBox -172.62600 180.38800 1066.51700 779.46850
zoomBox -79.74600 234.03700 973.52550 743.25550
zoomBox 66.30700 318.40000 827.29650 686.31050
zoomBox 171.83100 379.35200 721.64600 645.16750
zoomBox -281.89800 117.26950 1175.92100 822.07200
zoomBox -410.45200 43.01450 1304.62950 872.19400
zoomBox -739.62050 -147.11900 1634.19400 1000.53400
getCTSMode -engine -quiet
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postRoute -hold -pathReports -slackReports -numPaths 50 -prefix cache_controller_postRoute -outDir timingReports
optDesign -postRoute -hold
report_power
report_area
saveDesign cache_controller.enc
saveDesign cache_controller.enc
saveNetlist cache_controller_final_netlist.sv
streamOut cache_controller_gds.enc -libName DesignLib -units 2000 -mode ALL
streamOut cache_controller_gds.enc -mapFile streamOut.map -libName DesignLib -units 2000 -mode ALL
zoomBox -878.41700 -318.91450 1914.30600 1031.26550
zoomBox -1234.85900 -756.71400 2630.50200 1112.04750
zoomBox -248.79300 -151.33550 1466.28950 677.84450
zoomBox 54.87250 116.43850 950.15700 549.27600
zoomBox 102.11300 162.46800 863.10500 530.38000
zoomBox 174.51250 303.33050 571.75550 495.38300
zoomBox 218.49650 388.90700 394.75600 474.12200
zoomBox 223.75850 399.14550 373.57950 471.57850
zoomBox 243.02150 428.66450 309.49850 460.80350
zoomBox 251.74750 441.72900 281.24500 455.99000
zoomBox 255.02750 446.73950 270.42700 454.18450
zoomBox 249.10850 437.70100 289.94050 457.44200
zoomBox 233.45400 413.69500 341.72250 466.03900
fit
zoomBox -400.74850 209.86250 1057.06600 914.66300
zoomBox -284.47050 393.52500 768.80100 902.74350
zoomBox -239.05950 465.25250 656.22200 898.08850
zoomBox -92.57100 689.94500 304.67100 881.99700
zoomBox -7.26100 773.92600 168.99850 859.14100
zoomBox 2.94550 783.97350 152.76650 856.40650
zoomBox 10.89150 793.08150 138.23950 854.64950
zoomBox 32.26700 817.89800 98.74450 850.03750
zoomBox 50.64300 832.51300 75.71550 844.63450
zoomBox 57.67050 836.79000 68.79550 842.16850
zoomBox 59.62050 839.05600 64.55800 841.44300
zoomBox 59.85400 839.32700 64.05100 841.35600
zoomBox 57.66950 836.78800 68.79900 842.16850
zoomBox 51.87850 830.05700 81.38750 844.32350
zoomBox 40.31000 816.33050 106.81600 848.48350
zoomBox 5.96600 775.58000 182.30550 860.83350
zoomBox -85.09550 667.53150 382.46500 893.58000
zoomBox -326.54200 381.04600 913.18200 980.40750
zoomBox -812.55350 -195.62550 1981.47250 1155.18450
zoomBox -1281.68950 -512.46950 2585.47550 1357.16400
fit
zoomBox -561.68800 345.85900 1456.04800 1321.36100
zoomBox -561.68800 443.40900 1456.04800 1418.91100
zoomBox -1676.71750 -295.88800 2870.75100 1902.64750
zoomBox -2446.56900 -806.32150 3847.50550 2236.63450
zoomBox -2936.14100 -1130.92150 4468.65300 2449.02700
zoomBox -792.34300 -187.98300 2000.37200 1162.19300
zoomBox -171.85150 84.93650 1285.96350 789.73700
zoomBox 145.34400 227.82150 906.33350 595.73200
fit
zoomBox -64.91900 143.29700 830.36200 576.13300
zoomBox 155.49900 226.55300 552.74100 418.60500
zoomBox 254.76200 281.83100 431.02100 367.04600
zoomBox 266.63700 288.44450 416.45800 360.87750
zoomBox 309.38050 315.02800 365.88750 342.34700
zoomBox 323.78400 323.98750 348.85700 336.10950
zoomBox 325.50750 325.05950 346.81950 335.36300
zoomBox 328.21700 326.74500 343.61550 334.18950
zoomBox 319.36950 321.24150 354.07550 338.02050
zoomBox 304.80650 312.18200 371.29500 344.32700
zoomBox 293.02700 304.88750 385.05450 349.37950
zoomBox 249.73400 272.69500 457.14150 372.96900
zoomBox 236.00000 262.48250 480.00900 380.45200
zoomBox 219.84250 250.46800 506.91200 389.25550
zoomBox 178.47100 219.70450 575.79850 411.79800
zoomBox 151.78150 200.18300 619.22600 426.17550
zoomBox 81.39100 149.98150 728.37350 462.77400
zoomBox 36.62800 118.05700 797.78400 486.04800
zoomBox -340.96050 -149.35400 1374.49450 680.00600
fit
zoomBox -413.90700 31.00550 1301.16950 860.18250
zoomBox -288.29300 95.05000 1169.52200 799.85050
zoomBox -181.52100 149.48800 1057.62200 748.56850
zoomBox -13.62200 235.09100 881.65900 667.92700
zoomBox 107.68400 296.93950 754.52600 609.66400
zoomBox 155.05900 321.09400 704.87500 586.91000
zoomBox 229.55650 359.07650 626.79950 551.12900
zoomBox 304.40200 397.23650 548.35950 515.18100
zoomBox 322.26950 406.34600 529.63350 506.59900
zoomBox 373.59950 437.83700 465.60950 482.32050
zoomBox 393.16950 449.84350 441.19950 473.06450
zoomBox 401.41600 454.90300 430.91300 469.16350
zoomBox 403.38500 456.11100 428.45750 468.23250
zoomBox 404.99300 457.16000 426.30450 467.46350
zoomBox 406.35900 458.05200 424.47450 466.81000
zoomBox 407.52050 458.81000 422.91900 466.25450
zoomBox 408.50800 459.45450 421.59700 465.78250
zoomBox 409.34750 460.00200 420.47300 465.38100
zoomBox 410.06000 460.46750 419.51800 465.04000
zoomBox 410.66650 460.86300 418.70600 464.75000
zoomBox 411.18150 461.19950 418.01550 464.50350
zoomBox 412.30800 461.93500 416.50600 463.96450
zoomBox 412.57700 462.11050 416.14550 463.83550
zoomBox 413.00000 462.38650 415.57850 463.63300
zoomBox 412.57650 462.11000 416.14550 463.83550
zoomBox 412.30700 461.93400 416.50600 463.96400
zoomBox 411.99000 461.72700 416.93000 464.11550
zoomBox 411.17550 461.17950 418.01400 464.48550
zoomBox 409.43400 459.78650 420.56950 465.17000
zoomBox 406.58850 457.49650 424.72350 466.26400
zoomBox 399.83800 452.06400 434.57950 468.86050
zoomBox 386.90500 441.65650 453.46100 473.83400
zoomBox 362.13050 421.72000 489.63250 483.36250
zoomBox 372.72100 443.89150 439.27850 476.06950
zoomBox 379.15300 457.36100 408.68700 471.63950
zoomBox 381.77550 462.22450 397.19300 469.67850
zoomBox 382.20450 463.02150 395.31000 469.35750
zoomBox 383.36800 465.18000 390.20950 468.48750
zoomBox 382.20250 463.02050 395.31050 469.35750
zoomBox 381.77250 462.22350 397.19400 469.67900
zoomBox 380.67200 460.18200 402.01700 470.50150
zoomBox 378.18000 455.56050 412.93700 472.36400
zoomBox 375.80400 451.02500 423.91050 474.28250
zoomBox 374.29300 448.14050 430.88900 475.50250
zoomBox 370.39700 440.67650 448.73150 478.54850
zoomBox 367.90250 435.92150 460.06150 480.47700
zoomBox 364.96800 430.32750 473.39100 482.74600
zoomBox 361.51650 423.74650 489.07300 485.41550
zoomBox 357.45500 416.00400 507.52200 488.55600
zoomBox 352.67700 406.89500 529.22700 492.25050
zoomBox 431.92800 441.73900 510.26500 479.61200
zoomBox 461.60550 453.06650 496.36500 469.87150
zoomBox 472.49500 458.62650 487.91850 466.08300
zoomBox 473.80400 459.29850 486.91400 465.63650
zoomBox 477.13200 461.39000 482.94950 464.20250
zoomBox 478.78450 462.42850 480.98000 463.49000
zoomBox 478.15350 462.03200 481.73000 463.76100
zoomBox 477.86550 461.85100 482.07300 463.88500
zoomBox 477.52650 461.63800 482.47650 464.03100
zoomBox 477.12800 461.38750 482.95150 464.20300
zoomBox 479.54100 462.26000 482.12550 463.50950
zoomBox 479.83000 462.36450 482.02650 463.42650
zoomBox 480.73900 462.69300 481.71450 463.16450
zoomBox 479.53850 462.25850 482.12650 463.50950
zoomBox 476.35350 461.10600 483.21950 464.42550
zoomBox 469.94400 458.78650 485.42000 466.26850
zoomBox 450.91700 451.90100 491.95150 471.73950
zoomBox 445.52650 449.95000 493.80200 473.28950
zoomBox 439.18450 447.65500 495.97900 475.11300
zoomBox 431.72350 444.95500 498.54050 477.25850
zoomBox 418.51350 437.68600 510.99400 482.39700
zoomBox 400.23000 427.62600 528.23050 489.50950
zoomBox 388.60300 421.22800 539.19200 494.03250
zoomBox 374.92350 413.70150 552.08800 499.35400
zoomBox 425.65300 441.61400 504.26250 479.61900
zoomBox 431.72150 444.95350 498.54050 477.25800
zoomBox 445.06500 456.57650 474.71350 470.91050
zoomBox 446.66150 457.96700 471.86300 470.15100
zoomBox 450.98600 461.73350 464.14150 468.09350
zoomBox 452.06600 462.64600 461.57100 467.24150
zoomBox 452.84500 463.30550 459.71400 466.62650
zoomBox 453.15000 463.56350 458.98850 466.38600
zoomBox 454.08100 464.41650 456.67200 465.66900
zoomBox 453.14300 463.56300 458.98200 466.38600
zoomBox 454.08000 464.41600 456.67150 465.66900
zoomBox 454.16950 464.51600 456.37250 465.58100
zoomBox 454.36350 464.78700 455.51400 465.34300
zoomBox 454.46350 464.92800 455.06500 465.21900
zoomBox 454.47950 464.95100 454.99150 465.19850
zoomBox 454.51550 465.00150 454.83000 465.15350
zoomBox 454.44250 464.89900 455.15300 465.24250
zoomBox 454.27750 464.66900 455.88150 465.44450
zoomBox 453.79050 463.98700 458.04550 466.04400
zoomBox 452.50200 462.17850 463.78350 467.63250
zoomBox 451.18500 460.39500 469.55550 469.27650
zoomBox 446.72600 455.24900 488.13050 475.26650
zoomBox 436.58050 444.04150 529.89650 489.15650
zoomBox 419.88000 425.59500 598.64550 512.02150
zoomBox 387.89000 390.25800 730.34700 555.82350
zoomBox 376.07950 377.21200 778.97000 571.99500
zoomBox 362.18450 361.86350 836.17350 591.02000
zoomBox 326.60550 322.56300 982.64650 639.73500
zoomBox 303.98000 297.57050 1075.79300 670.71400
zoomBox 166.65650 68.31100 1906.12950 909.28300
fit
zoomBox -9.26350 280.61450 751.72550 648.52500
zoomBox 332.35550 423.93150 670.01150 587.17600
zoomBox 457.84300 478.37750 634.10250 563.59250
zoomBox 478.39950 487.29600 628.22000 559.72900
zoomBox 543.20000 515.41150 609.67700 547.55050
zoomBox 571.68250 529.52800 596.75500 541.64950
zoomBox 581.27650 534.28300 592.40250 539.66200
zoomBox 585.53350 536.39300 590.47100 538.78000
zoomBox 587.15600 537.19700 589.73450 538.44350
zoomBox 587.42200 537.32850 589.61400 538.38850
zoomBox 584.92900 536.09350 590.74450 538.90500
zoomBox 578.32050 532.81750 593.74250 540.27350
zoomBox 560.79900 524.13350 601.69150 543.90350
zoomBox 527.74450 507.36250 619.90700 551.91950
zoomBox 454.23150 470.11900 661.94450 570.54050
zoomBox 235.99350 359.55650 786.73900 625.82200
zoomBox -203.30100 137.00300 1037.94150 737.09850
zoomBox -1507.43150 -523.69050 1783.68700 1067.44550
fit
zoomBox -405.53500 36.82900 1309.54100 866.00600
zoomBox -272.80550 105.82400 1185.00950 810.62450
zoomBox -64.08750 214.31850 989.18400 723.53700
zoomBox 197.17700 346.61500 746.99150 612.43050
zoomBox 310.48550 414.88500 597.49250 553.64250
zoomBox 379.22600 456.36050 506.57300 517.92800
zoomBox 400.38250 469.12500 478.59100 506.93600
zoomBox 405.43300 472.17250 471.91050 504.31200
zoomBox 419.11350 480.42700 453.81550 497.20400
zoomBox 421.35450 481.77900 450.85150 496.03950
zoomBox 423.25950 482.92850 448.33200 495.05000
zoomBox 426.25500 484.73550 444.37000 493.49350
zoomBox 427.42500 485.44150 442.82250 492.88550
zoomBox 428.41950 486.04150 441.50750 492.36900
zoomBox 429.26450 486.55150 440.38950 491.93000
zoomBox 429.98300 486.98450 439.43950 491.55650
zoomBox 430.59300 487.35250 438.63150 491.23900
zoomBox 431.11150 487.66600 437.94500 490.96950
zoomBox 431.55300 487.93200 437.36150 490.74000
zoomBox 431.11150 487.66600 437.94500 490.96950
zoomBox 430.59250 487.35250 438.63150 491.23900
zoomBox 429.98150 486.98400 439.43950 491.55650
zoomBox 433.03450 488.44100 437.97200 490.82800
zoomBox 428.85050 486.44550 439.97850 491.82550
zoomBox 417.04700 479.50500 446.55400 493.77050
zoomBox 385.74950 461.10200 463.98900 498.92800
zoomBox 323.75950 423.30300 500.09250 508.55350
zoomBox 381.21600 469.00400 447.72050 501.15650
zoomBox 400.50300 484.39850 430.01200 498.66500
zoomBox 406.63200 491.70250 419.72600 498.03300
zoomBox 408.14800 493.22300 417.60900 497.79700
zoomBox 408.74000 493.81700 416.78200 497.70500
zoomBox 407.92050 493.04600 419.05200 498.42750
fit
zoomBox -406.44500 45.74750 1308.63050 874.92400
zoomBox -274.48850 122.32200 1183.32600 827.12250
zoomBox 7.62300 276.23200 902.90450 709.06800
zoomBox 68.91450 314.18600 829.90400 682.09650
zoomBox 121.01250 346.44650 767.85350 659.17050
zoomBox 165.29550 373.86800 715.11050 639.68350
zoomBox 202.93600 397.17600 670.27900 623.11950
zoomBox 234.93000 416.98800 632.17200 609.04000
zoomBox 262.12550 433.82850 599.78100 597.07250
zoomBox 304.89000 460.30950 548.84650 578.25350
zoomBox 321.59150 470.65150 528.95450 570.90400
zoomBox 348.04450 486.86650 497.86550 559.29950
zoomBox 358.54450 493.16400 485.89250 554.73200
zoomBox 367.46950 498.51650 475.71550 550.84950
zoomBox 381.46850 506.98800 459.67600 544.79850
zoomBox 386.94250 510.29650 453.41900 542.43550
zoomBox 398.94250 517.53000 439.76850 537.26800
zoomBox 404.20850 520.73200 433.70550 534.99250
zoomBox 408.02000 523.06950 429.33200 533.37300
zoomBox 410.78300 524.75850 426.18150 532.20300
zoomBox 404.19450 520.73050 433.69400 534.99250
fit
zoomBox -98.66750 274.91400 796.61400 707.75000
zoomBox 111.86850 423.15750 509.11050 615.20950
zoomBox 137.23650 441.00100 474.89250 604.24550
zoomBox 158.79900 456.16800 445.80700 594.92600
zoomBox 192.70600 480.01800 400.07000 580.27100
zoomBox 226.77200 503.97950 354.11950 565.54750
zoomBox 252.68700 522.20800 319.16350 554.34700
zoomBox 266.21400 531.72250 300.91650 548.50000
zoomBox 273.30550 536.72950 291.42050 545.48750
zoomBox 274.46700 537.54950 289.86500 544.99400
zoomBox 276.30550 538.86500 287.43150 544.24400
zoomBox 277.63100 539.83750 285.66950 543.72400
fit
zoomBox -410.08500 41.01500 1304.99100 870.19200
zoomBox -281.22300 113.56750 1176.59250 818.36850
zoomBox -171.69050 175.23750 1067.45350 774.31850
zoomBox -78.58700 227.65700 974.68550 736.87600
zoomBox 0.55050 272.21350 895.83300 705.05000
zoomBox 63.21500 308.63300 824.20500 676.54400
zoomBox 161.75350 365.90250 711.56950 631.71850
zoomBox 200.23700 388.26850 667.58150 614.21250
zoomBox 300.44500 450.73100 544.40250 568.67550
zoomBox 352.75400 483.33700 480.10200 544.90500
zoomBox 380.57250 500.61350 447.04900 532.75250
zoomBox 389.31300 505.69350 437.34350 528.91450
zoomBox 392.72700 507.67750 433.55300 527.41550
zoomBox 395.62850 509.36400 430.33100 526.14150
zoomBox 398.09450 510.79750 427.59200 525.05850
zoomBox 404.88550 514.58700 420.28350 522.03150
zoomBox 408.42950 516.56450 416.46800 520.45100
zoomBox 409.01000 516.88850 415.84300 520.19200
zoomBox 409.50350 517.16400 415.31150 519.97200
zoomBox 410.27900 517.59700 414.47600 519.62600
zoomBox 410.58150 517.76600 414.14950 519.49100
zoomBox 410.83950 517.91000 413.87200 519.37600
zoomBox 410.57650 517.78250 414.14400 519.50750
zoomBox 410.26500 517.60700 414.46300 519.63650
zoomBox 410.55750 517.78700 414.12600 519.51200
zoomBox 410.80550 517.94100 413.83900 519.40750
zoomBox 410.55500 517.79450 414.12400 519.52000
zoomBox 410.80500 517.94050 413.83900 519.40750
fit
zoomBox -181.05200 113.43800 1058.09000 712.51800
zoomBox 157.60050 254.16350 707.41550 519.97900
zoomBox 307.86200 316.69550 551.81900 434.64000
zoomBox 109.93000 234.32450 756.77650 547.05150
zoomBox 53.84950 210.98650 814.84700 578.90100
zoomBox -12.12700 183.53000 883.16500 616.37100
zoomBox -181.06250 113.22600 1058.09700 712.31450
zoomBox -288.49350 68.51800 1169.34100 773.32800
zoomBox -414.88350 15.92000 1300.21650 845.10850
fit
zoomBox -158.11200 158.38350 1081.03100 757.46400
zoomBox 196.70750 337.86600 746.52250 603.68150
zoomBox 324.23850 411.35050 611.24650 550.10850
zoomBox 345.13000 423.38850 589.08650 541.33250
zoomBox 410.98600 461.33550 519.23100 513.66800
zoomBox 436.09300 475.80200 492.59900 503.12050
zoomBox 449.19850 483.35350 478.69600 497.61450
zoomBox 454.42950 487.27000 469.82800 494.71450
zoomBox 457.15900 489.31400 465.19900 493.20100
zoomBox 458.31000 490.17600 463.24750 492.56300
zoomBox 457.15800 489.31350 465.19900 493.20100
zoomBox 456.63150 488.91950 466.09150 493.49300
zoomBox 456.01150 488.45550 467.14150 493.83650
zoomBox 455.27850 487.92500 468.37350 494.25600
zoomBox 453.40250 486.56700 471.52800 495.33000
zoomBox 450.80650 484.68750 475.89400 496.81650
zoomBox 449.15300 483.52650 478.66800 497.79600
zoomBox 444.92000 480.55450 485.77100 500.30450
getIoFlowFlag
getCTSMode -engine -quiet
zoomBox 436.04700 466.95150 514.30600 504.78700
zoomBox 411.76250 433.62700 588.14200 518.90000
zoomBox 371.49450 380.13950 709.38400 543.49700
zoomBox 265.77800 240.28850 1027.29700 608.45500
zoomBox 91.76350 10.50600 1550.59600 715.79850
zoomBox -122.65100 -272.80700 2252.81500 875.64450
fit
fit
zoomBox -397.52750 26.09150 1317.54900 855.26850
zoomBox -53.93450 190.84600 999.33700 700.06450
zoomBox 97.91850 263.25700 858.90850 631.16800
zoomBox 157.22300 291.53650 804.06500 604.26100
zoomBox 251.12750 334.60300 718.47100 560.54650
zoomBox 334.51750 378.30400 621.52550 517.06200
zoomBox 385.72900 405.14150 561.98850 490.35650
zoomBox 408.34650 416.99450 535.69450 478.56250
zoomBox 424.70850 425.55800 516.71850 470.04150
zoomBox 441.14800 434.16150 497.65350 461.48000
zoomBox 445.07200 436.21500 493.10200 459.43600
zoomBox 453.65250 440.70650 483.15000 454.96750
zoomBox 458.93100 443.46450 477.04600 452.22250
zoomBox 461.26400 444.68250 474.35300 451.01050
zoomBox 452.33250 441.57300 481.83300 455.83550
zoomBox 437.63050 436.43900 494.14650 463.76250
zoomBox 432.20300 434.54350 498.69250 466.68900
zoomBox 433.23350 442.01500 467.94350 458.79600
zoomBox 433.40200 443.23900 462.90600 457.50300
zoomBox 433.92750 446.59650 449.32900 454.04250
zoomBox 434.15200 448.01500 443.61100 452.58800
zoomBox 434.20550 448.35350 442.24650 452.24100
zoomBox 433.70200 445.18300 455.02350 455.49100
zoomBox 432.68950 438.80150 480.74250 462.03350
zoomBox 430.40600 424.41850 538.70800 476.77850
zoomBox 429.64750 419.85600 557.06150 481.45600
zoomBox 427.70500 408.17300 604.05700 493.43300
zoomBox 426.46950 400.74350 633.94300 501.04950
zoomBox 425.01650 392.00300 669.10300 510.01000
zoomBox 409.01700 295.77150 1056.20800 608.66500
zoomBox 671.40700 417.87400 958.56900 556.70650
zoomBox 794.07450 472.91550 921.49050 534.51650
zoomBox 808.75050 479.50050 917.05450 531.86150
zoomBox 821.11800 485.05900 913.17650 529.56600
zoomBox 839.95650 493.65100 906.46950 525.80750
zoomBox 847.16150 496.98000 903.69800 524.31350
zoomBox 853.28550 499.81050 901.34200 523.04400
zoomBox 866.67750 505.99850 896.19050 520.26700
zoomBox 869.87450 507.47600 894.96050 519.60400
zoomBox 839.95350 493.64950 906.47050 525.80800
zoomBox 779.72500 465.81700 929.63850 538.29450
zoomBox 643.92950 403.83450 981.79750 567.18150
zoomBox 600.90550 384.79650 998.39750 576.96950
zoomBox 550.58400 365.85750 1018.22200 591.94350
zoomBox 747.21700 405.90300 954.71150 506.21900
zoomBox 834.60300 420.40850 926.67050 464.92000
zoomBox 872.57550 428.32300 913.42800 448.07350
zoomBox 881.51400 431.17600 906.60300 443.30550
zoomBox 883.64800 431.85700 904.97350 442.16700
zoomBox 872.66750 428.21650 913.52150 447.96800
zoomBox 851.63350 421.24250 929.89800 459.08050
zoomBox 872.57600 424.70650 913.43100 444.45850
zoomBox 876.00700 425.27400 910.73350 442.06300
zoomBox 857.03900 415.92800 949.11550 460.44350
zoomBox 817.67900 394.68600 1025.19700 495.01350
zoomBox 728.97100 346.81200 1196.66600 572.92550
zoomBox 529.04750 238.91650 1583.11450 748.51950
zoomBox 195.64850 54.93200 2214.91050 1031.17150
zoomBox -255.76400 -321.98650 3612.50850 1548.18250
zoomBox -105.66250 108.91000 1610.71150 938.71450
zoomBox -11.16600 336.47450 636.16500 649.43550
zoomBox 13.30200 407.28300 300.52750 546.14600
zoomBox 16.22900 415.75450 260.37150 533.78850
zoomBox 21.07000 441.08650 148.51500 502.70150
zoomBox 21.86300 445.23600 130.19150 497.60900
zoomBox 24.04200 456.91200 80.59050 484.25100
zoomBox 24.39900 458.82450 72.46550 482.06300
zoomBox 25.36600 464.00550 50.45700 476.13600
zoomBox 25.87000 466.70900 38.96900 473.04200
zoomBox 25.95250 467.15200 37.08700 472.53500
zoomBox 26.02300 467.52850 35.48700 472.10400
zoomBox 26.08250 467.84850 34.12750 471.73800
fit
