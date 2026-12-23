int zlab = 7;
interface ifc; logic v; modport mp(input v); endinterface
module leaf(ifc.mp q, input logic a, output logic b);
  assign b = a & q.v;
endmodule
module m(ifc.mp p, output logic o);
  leaf l(.q(p), .a(minted), .b(o));
  initial $display(zlab);
endmodule
module top(output logic o);
  ifc i();
  m u(.p(i), .o(o));
endmodule
