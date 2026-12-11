interface ifc;
  realtime t;
endinterface
module top(output int a);
  ifc i();
  realtime t;
  assign a = $bits(i.t);
endmodule
