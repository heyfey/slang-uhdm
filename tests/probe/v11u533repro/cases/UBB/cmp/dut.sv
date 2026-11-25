module top(input wire [39:0] x, output wire o1, o2, output wire [39:0] o3);
  assign o1 = x == 'b1z;
  assign o2 = x === 'b10z;
  assign o3 = x | 'b1z;
endmodule
