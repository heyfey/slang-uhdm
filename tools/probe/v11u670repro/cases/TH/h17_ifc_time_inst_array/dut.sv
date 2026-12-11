interface ifc;
  time t;
endinterface
module m(output int a);
  ifc i();
  assign a = $bits(i.t);
endmodule
module top(output int a [3]);
  m u [3] (.a(a));
endmodule
