package pu;
  function automatic integer vb(integer value);
    return (value == 1) ? 32'd1 : 32'd2;
  endfunction
endpackage
package pq;
  parameter int unsigned N = 1;
  parameter int unsigned L = pu::vb(N);
endpackage
module top (output logic [7:0] o);
  assign o = 8'(pq::L);
endmodule
