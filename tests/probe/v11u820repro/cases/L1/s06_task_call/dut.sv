package pu;
  function automatic integer vb(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
endpackage
module top (output logic [31:0] o);
  import pu::*;
  task automatic t(output logic [31:0] y); y = vb(1); endtask
  always_comb t(o);
endmodule
