package pu;
  function automatic integer vb(integer value);
    case (value) 1: return 3; default: return 4; endcase
  endfunction
endpackage
module top (output logic [31:0] o);
  import pu::*;
  assign o = vb(1);
endmodule
