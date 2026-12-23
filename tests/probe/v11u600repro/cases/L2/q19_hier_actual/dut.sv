interface bif #(parameter int W = 4);
  logic [W-1:0] d;
  modport m(input d);
endinterface
module s(bif bus);
endmodule
module h;
  bif #(.W(6)) M();
endmodule
module top;
  h hh();
  bif #(.W(8)) N();
  s d1(.bus(hh.M));
  s d2(.bus(N));
endmodule
