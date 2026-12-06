interface bif #(parameter int W = 4);
  logic [W-1:0] d;
  modport m(input d);
endinterface
module s(bif bus);
endmodule
module top;
  bif #(6) M();
  bif #(8) N();
  s d1(M);
  s d2(N);
endmodule
