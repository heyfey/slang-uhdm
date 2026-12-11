interface ifc;
  time t;
endinterface
module m(output int a);
  ifc i();
  assign a = $bits(i.t);
endmodule
module top(output int a, output int b);
  m u1(.a(a));
  m u2(.a(b));
endmodule
