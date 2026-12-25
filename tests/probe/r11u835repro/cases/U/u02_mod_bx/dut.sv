module top(output logic signed [31:0] o);
  parameter int foo = 1'bx;
  assign o = foo;
endmodule
