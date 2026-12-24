package pu;
  function automatic integer vb(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
endpackage
package pq;
  parameter int unsigned L = pu::vb(1);
  typedef logic [L-1:0] t_t;
endpackage
module top (output logic [7:0] o);
  pq::t_t x;
  assign x = 0;
  assign o = 8'(x);
endmodule
