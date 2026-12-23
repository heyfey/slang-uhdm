// type casts: int'(3), logic [2:0]'(..) via typedef, unsigned'(4)
module top(output logic [31:0] o);
  typedef logic [2:0] t3;
  typedef enum int { A = int'(3), B = t3'(6), C = unsigned'(4) } e_t;
  e_t e;
  assign e = B;
  assign o = e;
endmodule
