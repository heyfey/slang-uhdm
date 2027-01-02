module top(input a, output b);
  wire wn;
  not #(wn) g (b, a);
endmodule
