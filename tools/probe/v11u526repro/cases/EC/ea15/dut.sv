// anonymous enum variables, cast of a cast width expression
module top(output logic [5:0] o);
  localparam int A = 2;
  enum logic [5:0] { M0 = (A*3)'(33), M1 = 6'(A << 3), M2 = 6'(64 + 7) } m;
  assign m = M2;
  assign o = m;
endmodule
