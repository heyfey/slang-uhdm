module top(input a, output b);
  reg r;
  initial begin #(1:2:3) r = a; end
endmodule
