module child(a, b, , c);
  input a, b, c;
endmodule
module dut(input i, input j);
  child u(i & j, i);
endmodule
