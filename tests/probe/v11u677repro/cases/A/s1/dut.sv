module child #(parameter P = 1) (a, b, , c);
  input a, b, c;
endmodule
module dut(input i, input j);
  child u({i, j}, i);
endmodule
