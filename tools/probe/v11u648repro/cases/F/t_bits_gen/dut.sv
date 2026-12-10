package p;
  typedef logic [1:0] t;
  typedef enum logic [1:0] {A, B} e;
endpackage
package q;
  typedef enum int {K0, K1, K2, K3} k_e;
endpackage
module dut import q::*; #(parameter int N = 4) (input logic [15:0] b, output logic [15:0] o);
  localparam int L = N + 1;
  function automatic int cf(int x);
    return x + 1;
  endfunction
  if (1) begin : g
    p::t [$bits(b)-13:0] v;
    assign v = b;
  end
  assign o = g.v;
endmodule
