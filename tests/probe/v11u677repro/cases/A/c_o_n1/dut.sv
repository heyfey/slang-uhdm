module child(a, , b);
  output a;
  input b;
endmodule
module dut(input i, output o);
  child u(o);
endmodule
