module top(input a, output b);
  reg [3:0] rg;
  bufif1 #(rg, rg, rg) g (b, a, a);
endmodule
