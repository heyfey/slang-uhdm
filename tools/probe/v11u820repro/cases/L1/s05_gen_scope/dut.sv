package pu;
  function automatic integer vb(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
endpackage
module top (output logic [31:0] o);
  import pu::*;
  if (1) begin : g
    assign o = vb(1);
  end
endmodule
