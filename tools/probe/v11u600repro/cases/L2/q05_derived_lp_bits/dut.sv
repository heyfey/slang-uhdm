interface bif #(parameter int W = 4);
  localparam int H = W * 2;
  logic [H-1:0] d;
  wire [$bits(d)-1:0] e = d;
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
