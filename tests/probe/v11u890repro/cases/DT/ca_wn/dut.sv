module top(input a, output b);
  wire [3:0] wn;
  assign #(wn) b = a;
endmodule
