package pu;
  function automatic integer vb(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
endpackage
package pq;
  parameter int unsigned N = 1;
endpackage
interface ifc (output logic [7:0] o);
  parameter int unsigned L = pu::vb(1);
  assign o = 8'(L);
endinterface
module top (output logic [7:0] o);
  ifc u (o);
endmodule
