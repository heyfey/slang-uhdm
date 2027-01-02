module top(input a, output b);
  reg r;
  initial r = #(1:2:3) a;
endmodule
