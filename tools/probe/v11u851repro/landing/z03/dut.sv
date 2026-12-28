module top #(parameter int W = 8, parameter logic [7:0] M = 8'h3C) (output logic [7:0] o, output logic [7:0] q);
  localparam int C = $countones(M);
  localparam int B = $bits(M) + W;
  localparam bit H = $onehot(M);
  localparam int U = $isunknown(M) ? 1 : W;
  localparam int K = $clog2(W) + $countones(M);
  assign o = C + B;
  assign q = $countones(M) + K;
endmodule
