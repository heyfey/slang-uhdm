interface bif #(parameter int W = 4);
  logic [W-1:0] d;
  modport m(input d);
endinterface
module s(interface bus);
endmodule
module top;
  bif #(.W(6)) M();
  bif #(.W(8)) N();
  s d1(.bus(M.m));
  s d2(.bus(N.m));
endmodule
