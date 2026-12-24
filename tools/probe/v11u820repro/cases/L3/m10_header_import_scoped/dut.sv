package pu;
  function automatic integer vb(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
endpackage
package pq;
  import pu::*;
  parameter int unsigned L = pu::vb(1);
endpackage
module top (output logic [7:0] o);
  assign o = 8'(pq::L);
endmodule
