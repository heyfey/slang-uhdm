interface ifc(output o);
  enum logic [6:0] { E = 7'h33 } v;
  assign o = E[0];
endinterface
module top(output o);
  ifc u(o);
endmodule
