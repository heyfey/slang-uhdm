module top(input a, output b);
  integer iv = 1;
  wire [3:0] wn;
  nmos #(iv,wn) g (b, a, a);
endmodule
