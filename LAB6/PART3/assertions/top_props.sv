// Top-level (apb_top) assertions.
module top_props(
    input logic        clk, resetn,
    input logic        PSEL, PENABLE, PWRITE,
    input logic [7:0]  PADDR,
    input logic [15:0] PWDATA,
    input logic        PREADY,
    input logic        start, done, c_data_available,
    input logic [4:0]  exception_flag);

    // APB write to CTRL (0x00) with bit 0 set, in the access phase
    wire ctrl_start_wr = PSEL && PENABLE && PWRITE && (PADDR == 8'h00) && PWDATA[0];

    // Prop 1: slave always ready (this DUT has no wait states)
    a_pready: assert property (@(posedge clk) disable iff (!resetn) PREADY)
        else $error("%m: PREADY dropped");

    // Prop 2: start only ever comes from an APB write to CTRL
    a_start_from_apb: assert property (@(posedge clk) disable iff (!resetn)
        $rose(start) |-> $past(ctrl_start_wr))
        else $error("%m: start rose without a CTRL write");

    // Prop 3: c_data_available rises 27 cycles after start rises
    c_latency: assert property (@(posedge clk) disable iff (!resetn)
        $rose(c_data_available) |-> $past($rose(start), 27))
        else $error("%m: c_data_available not 27 cycles after start");

    // Prop 4: done rises 18 cycles after start rises
    done_latency: assert property (@(posedge clk) disable iff (!resetn)
        $rose(done) |-> $past($rose(start), 18))
        else $error("%m: done not 18 cycles after start");

    // Prop 5: reset clears c_data_available
    rst_c_avail: assert property (@(posedge clk) !resetn |=> !c_data_available)
        else $error("%m: c_data_available high after reset");
endmodule