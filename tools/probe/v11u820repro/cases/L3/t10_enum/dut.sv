package pu;
  function automatic integer vb(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
endpackage
package pq;
  typedef enum int unsigned {A0, A1, A2} e_t;
  parameter int unsigned N = 1;
  parameter e_t L = e_t'(pu::vb(N));
endpackage
module top (output logic [7:0] o);
  assign o = 8'(pq::L);
endmodule
