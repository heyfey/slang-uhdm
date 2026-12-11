interface ifc;
  time t;
  modport mp(input t);
endinterface
module m(ifc.mp p, output int a);
  assign a = $bits(p.t);
endmodule
module top(output int a);
  ifc i();
  m u(.p(i), .a(a));
endmodule
