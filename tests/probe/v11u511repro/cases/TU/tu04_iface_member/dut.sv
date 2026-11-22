interface ifc;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u x;
endinterface
module top;
  ifc i();
endmodule
