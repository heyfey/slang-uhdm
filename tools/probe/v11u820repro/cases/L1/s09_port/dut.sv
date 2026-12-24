package pu;
  function automatic integer vb(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
endpackage

module sub (input logic [31:0] i, output logic [31:0] o);
  assign o = i;
endmodule
module top (output logic [31:0] o);
  import pu::*;
  sub u (.i(vb(1)), .o(o));
endmodule
