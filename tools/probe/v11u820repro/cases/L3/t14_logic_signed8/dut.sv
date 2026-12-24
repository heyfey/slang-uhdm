package pu;
  function automatic integer vb(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
endpackage
package pq;
  parameter int unsigned N = 1;
  parameter logic signed [7:0] L = pu::vb(N);
endpackage
module top (output logic [7:0] o);
  assign o = 8'(pq::L);
endmodule
