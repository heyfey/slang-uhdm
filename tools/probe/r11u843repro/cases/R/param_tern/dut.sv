module top(output [16:0] o);
  parameter P8 = 8;
  parameter P16 = P8 << 1;
  reg [P16:0] v;
  assign o = v;
endmodule
