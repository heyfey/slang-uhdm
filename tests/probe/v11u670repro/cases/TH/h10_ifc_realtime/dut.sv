interface ifc;
  realtime t;
endinterface
module top(output int a);
  ifc i();
  assign a = $bits(i.t);
endmodule
