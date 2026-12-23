interface bif #(parameter int W = 4);
  logic [W-1:0] d;
  modport m(input d);
endinterface
module s(bif bus);
endmodule
module top;
  bif #(.W(4)) M();
  bif #(4) N();
  s d1(.bus(M));
  s d2(.bus(N));
endmodule
