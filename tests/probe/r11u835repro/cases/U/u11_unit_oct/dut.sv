parameter int foo = 32'o17;
module top(output logic signed [31:0] o);
  assign o = foo;
endmodule
