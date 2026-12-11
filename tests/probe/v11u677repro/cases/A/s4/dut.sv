module child #(parameter P = 1) (a, b, , c);
  input a, b, c;
endmodule
module dut(input i);
  child #(.P(2)) u(i, i);
endmodule
