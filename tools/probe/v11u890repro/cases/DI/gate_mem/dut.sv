module top(input a, output b);
  reg [3:0] mem [0:1];
  buf #(mem[0]) g (b, a);
endmodule
