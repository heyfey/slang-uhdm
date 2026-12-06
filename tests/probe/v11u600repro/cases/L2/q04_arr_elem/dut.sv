interface bif #(parameter int W = 4);
  logic [W-1:0] d;
  modport m(input d);
endinterface
module s(bif bus);
endmodule
module top;
  bif #(.W(6)) M[2]();
  bif #(.W(8)) N();
  s d1(.bus(M[1]));
  s d2(.bus(N));
endmodule
