module dut (input [1:0] a, output [7:0] w);
  localparam [1:0] A = 1;
  assign w = {A, 1'b0};
endmodule
