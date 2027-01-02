module top(input a, output b);
  integer iv = 1;
  reg r;
  initial r = #(iv:2:3) a;
endmodule
