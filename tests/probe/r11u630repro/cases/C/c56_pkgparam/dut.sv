package p; parameter [1:0] A = 1; endpackage
module dut (output [2:0] w);
  assign w = {p::A, 1'b1};
endmodule
