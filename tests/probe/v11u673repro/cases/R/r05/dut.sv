interface ifc;
  int unsigned v;
  initial v = $coverage_control(1, 2, 3, $root);
endinterface
module top;
  ifc i1();
  initial $dumpvars(0, $root.top);
endmodule
