package pu;
  function automatic integer h(integer x);
    return (x == 1) ? 1 : 2;
  endfunction
  function automatic integer vb(integer value);
    return h(value) + 0;
  endfunction
endpackage
module top (output logic [31:0] o);
  import pu::*;
  assign o = vb(1);
endmodule
