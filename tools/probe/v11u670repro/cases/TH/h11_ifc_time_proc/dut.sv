interface ifc;
  time t;
endinterface
module top(output int a);
  ifc i();
  always_comb a = $bits(i.t);
endmodule
