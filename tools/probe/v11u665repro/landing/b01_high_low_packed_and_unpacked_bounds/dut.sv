module top(output logic o);
  logic [3:0] a [5:2];
  logic [$high(a)-$low(a)+1:0] x;
  logic y [$high(a):$low(a)];
  assign o = 1'b0;
endmodule
