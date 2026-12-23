int label = 7;
interface ifc;
  logic v;
  modport mp(input v);
  function automatic int get(); return label; endfunction
endinterface
module m(ifc.mp p, output int o);
  assign o = label + p.v;
endmodule
module top(output int o);
  ifc i();
  m u(.p(i), .o(o));
endmodule
