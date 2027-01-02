module top(input a, output b);
  wire [3:0] wn;
  bufif1 #(wn) g (b, a, a);
endmodule
