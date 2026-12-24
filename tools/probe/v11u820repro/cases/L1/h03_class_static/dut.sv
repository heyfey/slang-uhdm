package pu;
  class C;
    static function integer vb(integer value);
      return (value == 1) ? 1 : $clog2(value);
    endfunction
  endclass
endpackage
module top (output logic [31:0] o);
  import pu::*;
  assign o = C::vb(1);
endmodule
