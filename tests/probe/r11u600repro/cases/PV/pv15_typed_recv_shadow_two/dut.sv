interface bif #(parameter int W = 4);
  logic [W-1:0] d;
  modport m(input d);
endinterface
module s #(parameter int W = 2) (bif bus);
endmodule
module top;
  bif #(.W(6)) M();
  bif #(.W(8)) N();
  s #(6) d1(.bus(M));
  s #(8) d2(.bus(N));
endmodule
