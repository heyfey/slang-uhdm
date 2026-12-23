interface bif #(parameter int W = 4);
  logic [W-1:0] d;
  modport m(input d);
endinterface
module s(bif bus);
endmodule
module top;
  bif M();
  bif N();
  defparam M.W = 6;
  defparam N.W = 8;
  s d1(.bus(M));
  s d2(.bus(N));
endmodule
