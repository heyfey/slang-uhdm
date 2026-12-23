module top #(
    parameter A = 8'h3c,
    parameter B = 8'h0f,
    parameter logic [7:0] C = 8'ha5
) (
    input  logic [7:0] x,
    output logic [7:0] y,
    output logic [7:0] z
);
  function automatic logic [7:0] g(input logic [7:0] v);
    return v + 8'd1;
  endfunction
  localparam P0 = A[3:0] ^ B[3:0];
  localparam P1 = A[2] ^ B[1] ^ C[0];
  localparam P2 = g(A) ^ B;
  localparam P3 = $bits(A) ^ B[2];
  localparam P4 = 8'(A) & B[5:2];
  localparam P5 = B ^ A[7:4] ^ C;
  localparam P6 = (A[0] ? B : C) ^ A;
  assign y = x ^ P0 ^ P2 ^ {7'b0, P1};
  assign z = (g(B) ^ A[1]) | (C[7:4] ^ x[3:0]) | P3 | P4 | P5 | P6;
endmodule
