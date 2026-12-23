package pk;
  localparam int A = 6;
  localparam int B = 8;
endpackage
interface bif #(parameter int W = 4);
  logic [W-1:0] d;
  modport m(input d);
endinterface
module s(bif bus);
endmodule
module top;
  bif #(.W(pk::A)) M();
  bif #(.W(pk::B)) N();
  s d1(.bus(M));
  s d2(.bus(N));
endmodule
