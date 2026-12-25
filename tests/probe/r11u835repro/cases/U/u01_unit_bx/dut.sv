parameter int foo = 1'bx;
module top(output logic signed [31:0] o);
  assign o = foo;
endmodule
