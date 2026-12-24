package pu;
  function automatic integer vb(integer value);
    return (value <= 1) ? 1 : value * vb(value - 1);
  endfunction
endpackage
module top (output logic [31:0] o);
  import pu::*;
  assign o = vb(3);
endmodule
