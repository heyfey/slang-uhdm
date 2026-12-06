interface bif #(parameter int W = 4);
  logic [W-1:0] d;
  modport m(input d);
endinterface
module s(bif bus);
endmodule
module w #(parameter int P = 1);
  bif #(.W(P)) M();
  s d1(.bus(M));
endmodule
module top;
  w #(6) a();
  w #(8) b();
endmodule
