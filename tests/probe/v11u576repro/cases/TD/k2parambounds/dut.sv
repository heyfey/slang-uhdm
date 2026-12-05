module dut #(parameter int N = 2, parameter int M = 1) (input logic [15:0] a, output logic [N*M*8-1:0] o);
  typedef logic [7:0] e_t;
  e_t [N-1:0][M-1:0] v;
  assign v = {a};
  assign o = v;
endmodule
