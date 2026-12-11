module top(output logic o);
  logic [3:0] a [5:2];
  logic [$high(a) + 'd1:0] x;
  logic [$high(a) * 2 - 4'd1:0] y;
  logic [($high(a) + 1) / 2:0] z;
  assign o = 1'b0;
endmodule
