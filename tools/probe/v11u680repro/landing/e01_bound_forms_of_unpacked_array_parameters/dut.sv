module m #(parameter W = 4,
           parameter logic [W-1:0] T [0:1] = '{4'h1, 4'h2},
           parameter logic [W:1] U [0:1] = '{4'h3, 4'h4},
           parameter logic [2*W-1:W] V [1:0] = '{4'h5, 4'h6},
           parameter logic [0:W-1] A [2] = '{4'h7, 4'h8},
           parameter logic signed [W-1:0] S [0:1] = '{4'sh9, 4'shA},
           parameter logic [$clog2(W):0] C [0:1] = '{3'h1, 3'h2},
           parameter logic [W-1:0] R [0:1] = T)
          (input logic i, output logic [W-1:0] o);
  localparam logic [W-1:0] L [0:1] = '{4'hB, 4'hC};
  localparam logic [W-2:0] K [0:1] = '{default: 3'h5};
  assign o = T[i] ^ U[i] ^ V[i] ^ A[i] ^ S[i] ^ {1'b0, C[i]} ^ R[i] ^ L[i] ^ {1'b0, K[i]};
endmodule
module top(input logic i, output logic [3:0] o0, output logic [3:0] o1);
  m u0(.i(i), .o(o0));
  m #(.T('{4'hD, 4'hE}), .U('{default: 4'hF})) u1(.i(i), .o(o1));
endmodule
