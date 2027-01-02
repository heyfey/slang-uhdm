module top(input a, output b);
  integer iv = 1;
  reg r;
  initial r = #(iv) a;
endmodule
