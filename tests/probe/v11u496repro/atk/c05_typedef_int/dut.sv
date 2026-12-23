package p1;
  typedef int myint;
  parameter myint X = {16'h1, 16'h2};
endpackage
module dut (output logic [31:0] o);
  assign o = p1::X;
endmodule
