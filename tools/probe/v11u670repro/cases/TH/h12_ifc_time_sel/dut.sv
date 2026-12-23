interface ifc;
  time t;
endinterface
module top(output int a);
  ifc i();
  assign a = $bits(i.t[3:0]);
endmodule
