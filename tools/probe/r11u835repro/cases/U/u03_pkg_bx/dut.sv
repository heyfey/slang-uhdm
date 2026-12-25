package p;
  parameter int foo = 1'bx;
endpackage
module top(output logic signed [31:0] o);
  assign o = p::foo;
endmodule
