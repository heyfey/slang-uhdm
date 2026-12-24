package prim_util_pkg;
  function automatic integer vbits(integer value);
    return 1;
  endfunction
endpackage
package top_racl_pkg;
  parameter int unsigned N = 1;
  parameter int unsigned L = prim_util_pkg::vbits(N);
endpackage
module top (output logic [7:0] o);
  assign o = 8'(top_racl_pkg::L);
endmodule
