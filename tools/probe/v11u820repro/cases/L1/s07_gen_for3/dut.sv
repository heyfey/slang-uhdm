package pu;
  function automatic integer vb(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
endpackage
module top (output logic [31:0] o);
  import pu::*;
  logic [31:0] a [3];
  for (genvar i = 0; i < 3; i++) begin : g
    assign a[i] = vb(1);
  end
  assign o = a[0];
endmodule
