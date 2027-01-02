module top(input a, output b);
  wire [3:0] wn;
  buf #(wn) g (b, a);
endmodule
