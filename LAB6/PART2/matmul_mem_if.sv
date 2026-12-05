interface matmul_mem_if #(
    parameter int AWIDTH = 10,
    parameter int DATA_WIDTH = 32
) (input logic clk, rstn);
    logic [AWIDTH-1:0] addr;
    logic [DATA_WIDTH-1:0] data;
    logic enable;
endinterface