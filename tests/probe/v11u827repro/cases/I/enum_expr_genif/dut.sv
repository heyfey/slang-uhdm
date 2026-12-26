package op;
  parameter int OW = 4;
endpackage
package mp;
  parameter int W = 4;
  parameter int H = 2;
  typedef enum logic [2*H-1:0] { T = 4'h6, F = 4'h9 } m_t;
endpackage

module sync import mp::*; #(
  parameter int N = 1
) (
  input  logic [3:0] i,
  output m_t [N-1:0] o
);
  if (N > 0) begin : gen_if
    assign o[0] = m_t'(i);
  end
endmodule

module dut (input logic [3:0] i, output mp::m_t [0:0] o);
  sync u_sync (.i, .o);
endmodule
