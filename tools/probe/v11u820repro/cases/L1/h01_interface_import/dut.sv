package pu;
  function automatic integer vb(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
endpackage

interface ifc (output logic [31:0] o);
  import pu::*;
  assign o = vb(1);
endinterface
module top (output logic [31:0] o);
  ifc u (o);
endmodule
