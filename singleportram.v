module single_port_ram (
    input clk,
    input we,
    input [2:0] addr,
    input [7:0] din,
    output reg [7:0] dout
);

    // Memory declaration: 8 locations, 8 bits each
    reg [7:0] mem [0:7];

    // Synchronous read and write operation
    always @(posedge clk)
    begin
        if (we == 1'b1)
        begin
            mem[addr] <= din;
        end
        else
        begin
            dout <= mem[addr];
        end
    end

endmodule