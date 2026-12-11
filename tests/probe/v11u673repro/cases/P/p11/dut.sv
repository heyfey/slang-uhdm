interface ifc;
  int r;
  initial if (type(int) == type(int)) r = 1;
endinterface
module top;
  ifc i1();
  ifc i2();
endmodule
