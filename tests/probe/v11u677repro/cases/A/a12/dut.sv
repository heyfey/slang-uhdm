module child(a, , , b);
  input a;
  output b;
  assign b = a;
endmodule
module dut(input i, output o);
  child u(i, , , o);
endmodule
