interface bif #(parameter int W = 4);
  logic [W-1:0] d;
  modport m(input d);
endinterface
module s(bif bus);
endmodule
module top;
  bif #(.W(6)) M();
  bif #(.W(8)) N();
  if (1) begin : g
    s d1(.bus(M));
  end
  s d2(.bus(N));
endmodule
