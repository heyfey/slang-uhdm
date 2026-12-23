// inline anonymous enum with size casts
module top(output logic [3:0] o);
  enum logic [3:0] { A = 4'('d9), B = 4'(3), C } e;
  assign e = C;
  assign o = e;
endmodule
