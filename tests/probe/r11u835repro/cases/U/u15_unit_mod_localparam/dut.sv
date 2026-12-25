parameter int foo = 'd5;
module top(output logic signed [31:0] o);
  localparam int L = foo;
  assign o = L;
endmodule
