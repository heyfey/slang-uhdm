module child(a, , b);
  input a;
  input b;
endmodule
module dut(input i, output o);
  child u(i);
endmodule
