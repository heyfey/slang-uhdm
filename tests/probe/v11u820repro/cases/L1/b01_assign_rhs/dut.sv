package pu;
  function automatic integer vb(integer value);
    automatic integer r; r = 7; return r + value;
  endfunction
endpackage
module top (output logic [31:0] o);
  import pu::*;
  assign o = vb(1);
endmodule
