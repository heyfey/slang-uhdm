int label = 7;
interface ifc; logic v; modport mp(input v); endinterface
module m(input logic a, ifc.mp p, output int o);
  initial $display(label, a, p.v);
  assign o = 1;
endmodule
module top(output int o);
  ifc i();
  m u(.a(1'b1), .p(i), .o(o));
  initial $display(label);
endmodule
