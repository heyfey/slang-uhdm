interface ifc;
  int t [string];
endinterface
module sub (ifc p, output int o);
  always_comb o = p.t["a b"];
endmodule
module top (output int o);
  ifc i ();
  sub u (.p(i), .o(o));
endmodule
