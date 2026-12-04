int label = 7;
interface ifc; logic v; endinterface
module m(interface p, output int o);
  initial $display(label, p.v);
  assign o = 1;
endmodule
module top(output int o);
  ifc i();
  m u(.p(i), .o(o));
endmodule
