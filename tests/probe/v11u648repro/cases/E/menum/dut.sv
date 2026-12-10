module dut #(parameter int N = 4) (input logic [15:0] b, output logic [15:0] o);
  typedef enum logic [1:0] {A, B} e;
  typedef enum int {K0, K1, K2, K3} k_e;
  e [K3+1:0] a;
  assign a = b;
  assign o = a;
endmodule
