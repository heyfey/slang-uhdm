module top(output logic o);
  logic [3:0] a [5:2];
  logic [7:0] m [3:1][6:4];
  logic [9:2] v;
  logic [$high(m, 2):$low(m, 2)] x;
  logic [$high(v):0] y;
  logic [$left(a[2]):0] z;
  assign o = 1'b0;
endmodule
