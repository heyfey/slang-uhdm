module top;
  parameter bit P = 1'b1;
  parameter bit Q = 1'b0;
  localparam bit R = P <-> Q;
  logic [3:0] x = {3'b0, P <-> Q};
endmodule
