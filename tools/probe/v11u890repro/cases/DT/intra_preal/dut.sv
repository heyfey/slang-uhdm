module top(input a, output b);
  reg r;
  initial r = #(0.1) a;
endmodule
