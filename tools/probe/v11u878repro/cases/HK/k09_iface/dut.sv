interface ifc(input a);
  logic q;
  hz #4 u1 (q, a, a);
endinterface
module dut_top(input a);
  ifc i1 (a);
endmodule
