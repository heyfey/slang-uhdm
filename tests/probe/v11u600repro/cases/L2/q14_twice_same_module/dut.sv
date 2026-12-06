interface bif #(parameter int W = 4);
  logic [W-1:0] d;
  modport m(input d);
endinterface
module s(bif bus);
endmodule
module w(bif bus);
  s c(.bus(bus));
endmodule
module top;
  bif #(.W(6)) M();
  bif #(.W(8)) N();
  w d1(.bus(M));
  w d2(.bus(N));
endmodule
