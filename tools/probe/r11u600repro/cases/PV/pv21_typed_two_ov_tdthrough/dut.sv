interface bif #(parameter int W = 4);
  typedef logic [W-1:0] t_t;
  t_t d;
endinterface
interface wif #(parameter int W = 4) (bif b);
  typedef b.t_t u_t;
  u_t q;
  logic [W-1:0] e;
endinterface
module s(wif bus);
endmodule
module top;
  bif #(.W(6)) B1();
  bif #(.W(8)) B2();
  wif #(.W(6)) M(B1);
  wif #(.W(8)) N(B2);
  s d1(.bus(M));
  s d2(.bus(N));
endmodule
