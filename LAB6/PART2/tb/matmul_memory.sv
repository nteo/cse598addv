class matmul_memory extends uvm_object;
    `uvm_object_utils(matmul_memory)

    bit [31:0] mem[*];

    function new(string name = "matmul_memory");
        super.new(name);
    endfunction

    function void write_word(bit [31:0] data, bit[9:0] addr);
        mem[addr] = data;
    endfunction

    function void randomize_contents();
        bit [31:0] value;

        for (int unsigned addr = 0; addr < 1024; addr++) begin
            if (!std::randomize(value))
                `uvm_fatal("MATMUL_MEMORY", "Memory randomization failed")
            mem[addr] = value;
        end
    endfunction
endclass
