interface ifc #(parameter int P = 'b01) ();
  logic d;
  modport mp(input d);
endinterface
module rd(ifc.mp x);
endmodule
module top;
  ifc i1();
  rd r1(i1.mp);
endmodule
