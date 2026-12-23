interface bif #(parameter int W = 4);
  logic [W-1:0] d;
  if (W > 5) begin : g
    logic e;
  end
endinterface
module s(bif bus);
endmodule
module top;
  bif #(.W(6)) M();
  bif #(.W(8)) N();
  s d1(.bus(M));
  s d2(.bus(N));
endmodule
