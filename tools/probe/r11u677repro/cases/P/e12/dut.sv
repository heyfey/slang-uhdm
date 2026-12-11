interface ifc(a, , b);
  input a;
  output b;
  assign b = a;
endinterface
module dut(input i, output o);
  ifc u0(i, , o);
endmodule
