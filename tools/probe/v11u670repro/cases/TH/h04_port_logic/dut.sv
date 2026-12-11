interface ifc;
  logic [7:0] t;
endinterface
module m(ifc p, output int a);
  assign a = $bits(p.t);
endmodule
module top(output int a);
  ifc i();
  m u(.p(i), .a(a));
endmodule
