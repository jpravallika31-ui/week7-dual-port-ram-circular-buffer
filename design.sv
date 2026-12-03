
`timescale 1ns/1ps

module dual_port_ram (
    input wire clk,
    input wire we,
    input wire [3:0] wr_addr,
    input wire [3:0] rd_addr,
    input wire [7:0] data_in,
    output reg [7:0] data_out
);

    reg [7:0] mem [0:15];

    // Synchronous write
    always @(posedge clk) begin
        if (we)
            mem[wr_addr] <= data_in;
    end

    // Synchronous read
    always @(posedge clk) begin
        data_out <= mem[rd_addr];
    end

endmodule
