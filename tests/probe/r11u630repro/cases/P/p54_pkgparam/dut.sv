package p; parameter [1:0] A = 1; endpackage
module dut (input [1:0] a, output [7:0] w);
  assign w = {p::A, 1'b0};
endmodule
