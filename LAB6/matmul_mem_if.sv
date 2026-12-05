interface matmul_mem_if #(
    parameter int AWIDTH = 10,
    parameter int DATA_WIDTH = 32
);
    logic clk;
    logic rstn;
    logic [AWIDTH-1:0] addr;
    logic [DATA_WIDTH-1:0] data;
    logic enable;

    modport RAM_READ (
        input clk;
        input rstn;
        input addr;
        output data;
        input enable;
    );

    modport MATMUL_READ (
        output clk;
        output rstn;
        output addr;
        input data;
        output enable;
    );

    modport RAM_WRITE (
        input clk;
        input rstn;
        input addr;
        input data;
        input enable;
    );

    modport MATMUL_WRITE (
        output clk;
        output rstn;
        output addr;
        output data;
        output enable;
    );
endinterface