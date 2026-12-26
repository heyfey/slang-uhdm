package mp;
  parameter int W = 4;
  typedef enum logic [W-1:0] {
    T = 4'h6,
    F = 4'h9
  } m_t;
endpackage

module sync import mp::*; #(
  parameter int N = 1
) (
  input  logic [3:0]          i,
  output logic [N-1:0][3:0]   o
);
  for (genvar j = 0; j < N; j++) begin : gen_buffs
    always_comb o[j] = m_t'(i);
  end
endmodule

module dut (input logic [3:0] i, output logic [0:0][3:0] o);
  sync u_sync (.i, .o);
endmodule
