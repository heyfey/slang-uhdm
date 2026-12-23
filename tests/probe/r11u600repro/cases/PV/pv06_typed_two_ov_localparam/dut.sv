interface bif #(parameter int W = 4);
  localparam int L = W * 2;
  logic [L-1:0] d;
endinterface
module s(bif bus);
endmodule
module top;
  bif #(.W(6)) M();
  bif #(.W(8)) N();
  s d1(.bus(M));
  s d2(.bus(N));
endmodule
