module top(input a, output b);
  wire [3:0] wn;
  and #(wn) g (b, a, a);
endmodule
