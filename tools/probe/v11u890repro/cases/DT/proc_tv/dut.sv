module top(input a, output b);
  time tv;
  reg r;
  initial begin #(tv) r = a; end
endmodule
