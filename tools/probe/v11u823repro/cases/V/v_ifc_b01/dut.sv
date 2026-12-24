interface ifc #(parameter int P = 'b01) ();
  logic [P:0] d;
  modport mp(input d);
endinterface
module rd(ifc.mp x);
endmodule
module top;
  ifc i1();
  ifc #(.P(2)) i2();
  rd r1(i1.mp);
  rd r2(i2.mp);
endmodule
