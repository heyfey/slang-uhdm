package pu;
  function automatic integer vb(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
endpackage
package pq;
  parameter int unsigned N = 1;
  parameter int unsigned L = pu::vb(N);
endpackage
module top (output logic [7:0] o);
  assign o = 0;
endmodule
