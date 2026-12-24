package pu;
  function automatic integer vb(integer value);
    if (value == 1) return 1; else return 2;
  endfunction
endpackage
module top (output logic [31:0] o);
  import pu::*;
  assign o = vb(1);
endmodule
