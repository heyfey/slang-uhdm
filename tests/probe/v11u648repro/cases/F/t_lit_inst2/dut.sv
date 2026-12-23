package p;
  typedef logic [1:0] t;
  typedef enum logic [1:0] {A, B} e;
endpackage
package q;
  typedef enum int {K0, K1, K2, K3} k_e;
endpackage
module mid import q::*; #(parameter int N = 4) (input logic [15:0] b, output logic [15:0] o);
  localparam int L = N + 1;
  function automatic int cf(int x);
    return x + 1;
  endfunction
  p::t [3:0] v;
  assign v = b;
  assign o = v;
endmodule
module dut (input logic [15:0] b, output logic [15:0] o, output logic [15:0] o2);
  mid u1 (.b(b), .o(o));
  mid #(.N(3)) u2 (.b(b), .o(o2));
endmodule
