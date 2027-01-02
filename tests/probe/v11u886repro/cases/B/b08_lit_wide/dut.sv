module top(input a, input [15:0] v, output y);
  parameter A = 40'hAB_CDEF_0123;
  localparam [63:0] P = A;
  foo u1(.x(P), .y(y), .a(a));
endmodule
