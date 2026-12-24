package pu;
  function automatic integer vb(integer value);
    return (value == 1) ? $clog2(value) : 9;
  endfunction
endpackage
package pq;
  parameter int unsigned N = 4;
  parameter int unsigned L = pu::vb(N);
endpackage
module top (output logic [7:0] o);
  assign o = 8'(pq::L);
endmodule
