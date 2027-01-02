module top(input a, output b);
  wire [3:0] wn;
  nmos #(wn) g (b, a, a);
endmodule
