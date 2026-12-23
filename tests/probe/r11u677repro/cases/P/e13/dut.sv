module child(a, , b);
  input a;
  output b;
  assign b = a;
endmodule
module dut(input i, output o);
  child u0(i, , o);
  child u1(i, , o);
endmodule
