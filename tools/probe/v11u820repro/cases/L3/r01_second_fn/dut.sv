package pu;
  function automatic integer h(integer x);
    return (x == 1) ? 1 : 2;
  endfunction
  function automatic integer vb(integer value);
    return h(value);
  endfunction
endpackage
package pq;
  parameter int unsigned N = 1;
  parameter int unsigned L = pu::vb(N);
endpackage
module top (output logic [7:0] o);
  assign o = 8'(pq::L);
endmodule
