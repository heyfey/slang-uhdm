// shortint / longint / integer / byte casts, positive and negative
module top(output logic [31:0] o);
  typedef enum integer { A = shortint'(-2), B = longint'(-5), C = integer'(-1), D = byte'(5), E = shortint'(70000), F = integer'(8) } e_t;
  e_t e;
  assign e = D;
  assign o = e;
endmodule
