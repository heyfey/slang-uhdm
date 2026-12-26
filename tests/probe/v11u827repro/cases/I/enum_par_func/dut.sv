package op;
  parameter int OW = 4;
endpackage
package mp;
  parameter int W = 4;
  parameter int H = 2;
  typedef enum logic [W-1:0] { T = 4'h6, F = 4'h9 } m_t;
endpackage

module sync import mp::*; #(
  parameter int N = 1
) (
  input  logic [3:0] i,
  output m_t [N-1:0] o
);
  function automatic m_t cv(logic [3:0] v); return m_t'(v); endfunction
  for (genvar j = 0; j < N; j++) begin : gen_f
    assign o[j] = cv(i);
  end
endmodule

module dut (input logic [3:0] i, output mp::m_t [0:0] o);
  sync u_sync (.i, .o);
endmodule
