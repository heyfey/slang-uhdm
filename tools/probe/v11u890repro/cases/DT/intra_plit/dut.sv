module top(input a, output b);
  reg r;
  initial r = #(5) a;
endmodule
