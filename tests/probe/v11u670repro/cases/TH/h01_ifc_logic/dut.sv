interface ifc;
  logic [7:0] t;
endinterface
module top(output int a);
  ifc i();
  assign a = $bits(i.t);
endmodule
