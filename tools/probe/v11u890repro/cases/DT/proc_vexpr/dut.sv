module top(input a, output b);
  integer iv = 1;
  reg r;
  initial begin #(iv+1) r = a; end
endmodule
