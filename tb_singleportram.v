`timescale 1ns / 1ps

module tb_single_port_ram;

    reg clk;
    reg we;
    reg [2:0] addr;
    reg [7:0] din;

    wire [7:0] dout;

    // Instantiate RAM module
    single_port_ram uut (
        .clk(clk),
        .we(we),
        .addr(addr),
        .din(din),
        .dout(dout)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial
    begin

        // Initialize signals
        clk = 0;
        we = 1;
        addr = 0;
        din = 0;

        // WRITE OPERATIONS

        #10;
        addr = 3'b000;
        din = 8'hA5;

        #10;
        addr = 3'b001;
        din = 8'hB5;

        #10;
        addr = 3'b010;
        din = 8'hC5;

        #10;
        addr = 3'b011;
        din = 8'hD5;

        // READ OPERATIONS

        #10;
        we = 0;
        addr = 3'b000;

        #10;
        addr = 3'b001;

        #10;
        addr = 3'b010;

        #10;
        addr = 3'b011;

        #10;

        $display("RAM Simulation Completed");

        $finish;

    end

    // Display signals in simulation console
    initial
    begin
        $monitor("Time=%0t WE=%b Address=%d DIN=%h DOUT=%h",
                  $time, we, addr, din, dout);
    end

endmodule