package pu;
  function automatic integer vb(integer value);
    return value + 5;
  endfunction
endpackage
module top (output logic [31:0] o);
  import pu::*;
  assign o = vb(1);
endmodule
