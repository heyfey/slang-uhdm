module top(output logic o);
  logic [3:0] a [5:2];
  logic [$size(a)-1:0] x;
  logic [$bits(a)-1:0] y;
  logic [$dimensions(a):0] z;
  assign o = 1'b0;
endmodule
