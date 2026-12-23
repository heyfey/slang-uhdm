interface ifc; logic v; endinterface
module child(i, , b);
  ifc i;
  output b;
  assign b = i.v;
endmodule
module dut(output o);
  ifc u();
  child c(u, , o);
endmodule
