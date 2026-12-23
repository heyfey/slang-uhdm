module child(a, b, , c);
  input a;
  output b;
  input c;
  assign b = a & c;
endmodule
module dut(input i, output o);
  child u(i, o, , i);
endmodule
