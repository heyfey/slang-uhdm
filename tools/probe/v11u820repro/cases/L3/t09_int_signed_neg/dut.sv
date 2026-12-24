package pu;
  function automatic integer vb(integer value);
    return (value == 1) ? -3 : $clog2(value);
  endfunction
endpackage
package pq;
  parameter int unsigned N = 1;
  parameter int L = pu::vb(N);
endpackage
module top (output logic [7:0] o);
  assign o = 8'(pq::L);
endmodule
