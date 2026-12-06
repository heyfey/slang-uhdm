interface bif #(parameter int W = 4);
  logic [W-1:0] d;
  logic e;
  assign e = (W > 5) ? d[0] : 1'b0;
  modport m(input d, e);
endinterface
module s(bif bus);
endmodule
module top;
  bif #(.W(6)) M();
  bif #(.W(8)) N();
  s d1(.bus(M));
  s d2(.bus(N));
endmodule
