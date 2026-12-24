package pu;
  function automatic integer vb(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
endpackage
module top (output logic [31:0] o);
  import pu::*;
  assign o[7:0] = vb(1);
  assign o[31:8] = 0;
endmodule
