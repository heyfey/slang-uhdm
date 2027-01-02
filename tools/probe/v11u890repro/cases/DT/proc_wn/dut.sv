module top(input a, output b);
  wire [3:0] wn;
  reg r;
  initial begin #(wn) r = a; end
endmodule
