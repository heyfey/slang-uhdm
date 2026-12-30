module m(input var int a, output var logic signed [3:0] q);
  assign q = a[3:0];
endmodule
