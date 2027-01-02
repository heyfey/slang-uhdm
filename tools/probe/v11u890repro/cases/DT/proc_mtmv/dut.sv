module top(input a, output b);
  integer iv = 1;
  reg r;
  initial begin #(iv:2:3) r = a; end
endmodule
