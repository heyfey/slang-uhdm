module top(input wire s, output wire [39:0] o1);
  assign o1 = s ? 'b1z : 'b10z;
endmodule
