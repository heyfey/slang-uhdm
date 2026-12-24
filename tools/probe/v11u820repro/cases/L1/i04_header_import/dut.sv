package pu;
  function automatic integer vb(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
endpackage
module top import pu::*; (output logic [31:0] o);
  assign o = vb(1);
endmodule
