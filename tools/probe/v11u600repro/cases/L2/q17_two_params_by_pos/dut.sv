interface bif #(parameter int W = 4, parameter int D = 2);
  logic [W-1:0] d [D];
  modport m(input d);
endinterface
module s(bif bus);
endmodule
module top;
  bif #(6, 3) M();
  bif #(8) N();
  s d1(.bus(M));
  s d2(.bus(N));
endmodule
