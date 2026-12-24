package pu;
  function automatic integer vb(integer value);
    vb = (value == 1) ? 1 : 2;
  endfunction
endpackage
module top (output logic [31:0] o);
  import pu::*;
  assign o = vb(1);
endmodule
