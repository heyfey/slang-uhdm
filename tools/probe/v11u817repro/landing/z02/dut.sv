package pk;
  parameter int W = 4;
  parameter int H = 2;
  parameter type T = logic [7:0];
  function automatic int twice(int x); return 2 * x; endfunction
endpackage
package pq;
  parameter int W = 9;
  parameter int Z = 1;
endpackage
import pk::*;
import pk::H;
import pk::W, pq::Z;
import pk::twice;
class cfg_c;
  int w = W;
  int z = Z;
endclass
class box_c #(int N = H, type U = T);
  U payload;
  cfg_c cfg;
  function int size(); return N * W + twice(Z); endfunction
endclass
program pg;
  box_c #(W) b;
  initial $display("%0d", H + Z);
endprogram
module mid #(parameter int P = W) (output logic [P-1:0] o);
  box_c #(P, logic [3:0]) q;
  assign o = P'(H + Z);
endmodule
module y02 (output logic [3:0] o0, output logic [8:0] o1);
  mid u0 (o0);
  mid #(.P(pq::W)) u1 (o1);
endmodule
