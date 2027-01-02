module top(input a, output b);
  integer iv = 1;
  bufif1 #(iv+1) g (b, a, a);
endmodule
