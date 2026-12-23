module child(a, b, , c, d);
  input a, b, c, d;
endmodule
module dut(input i);
  child u(i, i, , i);
endmodule
