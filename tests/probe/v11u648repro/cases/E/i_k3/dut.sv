package p;
  typedef enum logic [1:0] {A, B} e;
  parameter int PW = 3;
endpackage
package q;
  typedef enum int {K0, K1, K2, K3} k_e;
  typedef enum logic [3:0] {M0, M1, M2, M3} m_e;
  typedef enum bit signed [3:0] {S0, S1, S2, S3} s_e;
  typedef enum {D0, D1, D2, D3} d_e;
endpackage
module dut import q::*, p::*; #(parameter int N = 4) (input logic [15:0] b, output logic [15:0] o);
  localparam int L = N + 1;
  e [K3+1:0] a;
  assign a = b;
  assign o = a;
endmodule
