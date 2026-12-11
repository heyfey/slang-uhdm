module child(a, , b, , c);
  input a, b, c;
endmodule
module dut(input i);
  child u(i, , i);
endmodule
