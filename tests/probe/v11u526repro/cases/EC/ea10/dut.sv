// other integer type casts: byte, shortint, longint, integer
module top(output logic [15:0] o);
  typedef enum shortint { A = byte'(200), B = shortint'(5), C = longint'(9), D = integer'(3) } e_t;
  e_t e;
  assign e = A;
  assign o = e;
endmodule
