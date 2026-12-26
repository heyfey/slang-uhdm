package op;
  parameter int OW = 4;
endpackage
package mp;
  parameter int W = 4;
  parameter int H = 2;
  typedef enum logic [W-1:0] { T = 4'h6, F = 4'h9 } b_t; typedef b_t m_t;
endpackage

module sync import mp::*; #(
  parameter int N = 1
) (
  input  logic [3:0] i,
  output m_t [N-1:0] o
);
  localparam m_t LP = m_t'(4'h6);
  for (genvar j = 0; j < N; j++) begin : gen_d
    assign o[j] = LP;
  end
endmodule

module dut (input logic [3:0] i, output mp::m_t [0:0] o);
  sync u_sync (.i, .o);
endmodule
