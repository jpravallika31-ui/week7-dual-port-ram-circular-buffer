`timescale 1ns/1ps


module ram_tb;

reg clk;
reg we;
reg [3:0] wr_addr;
reg [3:0] rd_addr;
reg [7:0] data_in;

wire [7:0] data_out;

integer i;
integer errors;

reg [7:0] expected [0:15];

dual_port_ram DUT (
.clk(clk),
.we(we),
.wr_addr(wr_addr),
.rd_addr(rd_addr),
.data_in(data_in),
.data_out(data_out)
);

always #5 clk = ~clk;

initial begin
clk = 0;
we = 0;
wr_addr = 0;
rd_addr = 0;
data_in = 0;
errors = 0;

$dumpfile("week7.vcd");
$dumpvars(0, ram_tb);

$display("WEEK 7: DUAL PORT RAM TESTING");

// Sequential writes to all 16 locations
$display("Starting memory write test");

for (i = 0; i < 16; i = i + 1) begin
@(negedge clk);
we = 1;
wr_addr = i;
data_in = (i * 16) + i;
expected[i] = (i * 16) + i;
end

@(negedge clk);
we = 0;

// Sequential reads from all 16 locations
$display("Starting memory read test");

for (i = 0; i < 16; i = i + 1) begin
@(negedge clk);
rd_addr = i;

@(posedge clk);
#1;

if (data_out !== expected[i]) begin
$display("FAIL: Address=%0d Expected=%h Got=%h",
i, expected[i], data_out);
errors = errors + 1;
end
else begin
$display("PASS: Address=%0d Data=%h",
i, data_out);
end
end

// Write protection test
$display("Testing write enable protection");

@(negedge clk);
we = 0;
wr_addr = 4'd5;
data_in = 8'hFF;
rd_addr = 4'd5;

@(posedge clk);
#1;

if (data_out !== expected[5]) begin
$display("FAIL: Write protection failed");
errors = errors + 1;
end
else begin
$display("PASS: Write disabled, memory unchanged");
end

// Simultaneous read and write at different addresses
$display("Testing simultaneous read and write");

@(negedge clk);
we = 1;
wr_addr = 4'd10;
data_in = 8'hAA;
rd_addr = 4'd5;

@(posedge clk);
#1;

if (data_out !== expected[5]) begin
$display("FAIL: Simultaneous read test failed");
errors = errors + 1;
end
else begin
$display("PASS: Read and write on separate addresses");
end

@(negedge clk);
we = 0;
rd_addr = 4'd10;

@(posedge clk);
#1;

if (data_out !== 8'hAA) begin
$display("FAIL: New data not stored correctly");
errors = errors + 1;
end
else begin
$display("PASS: Newly written data verified");
end

if (errors == 0)
$display("ALL TESTS PASSED!");
else
$display("TESTS FAILED: %0d errors", errors);

#10;
$finish;
end

endmodule
