package op;
  parameter int OW = 4;
endpackage
package mp;
  parameter int W = 4;
  parameter int H = 2;
  typedef union packed { logic [W-1:0] a; logic [W-1:0] b; } m_t;
endpackage

module sync import mp::*; #(
  parameter int N = 1
) (
  input  logic [3:0] i,
  output m_t [N-1:0] o
);
  for (genvar j = 0; j < N; j++) begin : gen_buffs
    assign o[j] = m_t'(i);
  end
endmodule

module dut (input logic [3:0] i, output mp::m_t [0:0] o);
  sync u_sync (.i, .o);
endmodule
