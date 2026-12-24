package pu;
  function automatic int vb(int value);
    return (value == 1) ? 1 : 2;
  endfunction
endpackage
package pq;
  parameter int unsigned L = pu::vb(1);
endpackage
module top (output logic [7:0] o);
  assign o = 0;
endmodule
