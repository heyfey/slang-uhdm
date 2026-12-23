// literal size casts: 3'('d2), 3'(5), 3'(9) (truncates)
module top(output logic [2:0] o);
  typedef enum logic [2:0] { A = 3'('d2), B = 3'(5), C = 3'(9) } e_t;
  e_t e;
  assign e = C;
  assign o = e;
endmodule
