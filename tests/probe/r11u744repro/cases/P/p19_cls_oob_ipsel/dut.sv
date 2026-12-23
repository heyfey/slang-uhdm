package q;
  class c;
    extern function int h(bit [31:0] a);
  endclass
  function int c::h(bit [31:0] a);
    bit [31:0] crc1;
    crc1 = a;
    h = crc1[0 +: 8];
  endfunction
endpackage
package r;
  import q::*;
  class d extends c; endclass
endpackage
module top;

endmodule
