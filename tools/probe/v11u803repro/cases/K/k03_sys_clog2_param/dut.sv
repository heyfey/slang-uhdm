`define CL(W) $clog2``(W)
module top(output int y);
  localparam int P = `CL(16) + 1;
  assign y = P;
endmodule
