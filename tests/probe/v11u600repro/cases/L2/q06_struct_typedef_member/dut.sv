interface bif #(parameter int W = 4);
  typedef struct packed { logic [W-1:0] x; logic y; } t_t;
  t_t d;
  modport m(input d);
endinterface
module s(bif bus);
endmodule
module top;
  bif #(.W(6)) M();
  bif #(.W(8)) N();
  s d1(.bus(M));
  s d2(.bus(N));
endmodule
