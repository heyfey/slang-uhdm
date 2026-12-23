// v11u550 E/ea17_nontop
module sub(output logic [15:0] o);
  enum {A = 3, B} e;
  assign o = B;
endmodule
module top(output logic [15:0] o);
  sub u(.o(o));
endmodule
