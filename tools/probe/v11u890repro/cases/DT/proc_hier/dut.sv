module top(input a, output b);
  integer iv = 1;
  reg r;
  initial begin #(top.iv) r = a; end
endmodule
