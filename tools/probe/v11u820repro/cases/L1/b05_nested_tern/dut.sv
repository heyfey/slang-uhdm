package pu;
  function automatic integer vb(integer value);
    return (value == 1) ? ((value > 0) ? 1 : 2) : 3;
  endfunction
endpackage
module top (output logic [31:0] o);
  import pu::*;
  assign o = vb(1);
endmodule
