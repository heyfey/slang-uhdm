module c2(output o, input i);
  parameter P = 0;
  assign o = i;
endmodule
module m(input a, output z);
  wire [1:0] w;
  c2 #(1) u(1'b0, n);
  assign z = a;
endmodule
