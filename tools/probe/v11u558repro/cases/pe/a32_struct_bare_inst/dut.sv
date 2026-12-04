typedef struct packed { logic [1:0] x; logic y; } s_t;
module sub(.a(b), o);
  input s_t b;
  output o;
  assign o = b.y;
endmodule
module top(input s_t p, output logic o);
  sub u(.a(p), .o(o));
endmodule
