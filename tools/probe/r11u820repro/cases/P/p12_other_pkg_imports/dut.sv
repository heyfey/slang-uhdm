package prim_util_pkg;
  function automatic integer vbits(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
endpackage
package lc_pkg;
  import prim_util_pkg::vbits;
  parameter int W = 5;
endpackage
package top_racl_pkg;
  parameter int unsigned N = 1;
  parameter int unsigned L = prim_util_pkg::vbits(N);
endpackage
module top (output logic [7:0] o);
  assign o = 8'(top_racl_pkg::L + lc_pkg::W);
endmodule
