package pu;
  function automatic integer vb(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
endpackage
package pz;
  parameter int unsigned Z = pu::vb(8);
endpackage
package pq;
  parameter int unsigned L = pu::vb(1);
endpackage
module top (output logic [7:0] o);
  assign o = 8'(pq::L);
endmodule
