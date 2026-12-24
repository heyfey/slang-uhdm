package prim_util_pkg;
  function automatic integer vbits(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
endpackage
module top (output logic [31:0] o);
  import prim_util_pkg::*;
  assign o = prim_util_pkg::vbits(1);
endmodule
