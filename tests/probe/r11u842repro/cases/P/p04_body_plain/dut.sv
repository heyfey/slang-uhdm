`define PD localparam X = 1; localparam I = 3;

module t (output [1:0] w);
  localparam X = 1; localparam I = 3;
  localparam J = 2;
  assign w = X + I + J;
endmodule
