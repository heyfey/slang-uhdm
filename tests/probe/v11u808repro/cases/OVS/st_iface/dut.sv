interface ifc;
  localparam p = 2'b11 + 2'b01;
  int x;
endinterface
module top(output int o);
  ifc i();
  assign o = i.p;
endmodule
