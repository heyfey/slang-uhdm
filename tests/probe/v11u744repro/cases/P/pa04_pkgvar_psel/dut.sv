package q;
  bit [31:0] pv;
  function int h(bit [31:0] a);
    bit [31:0] crc1;

    crc1 = a;
    h = pv[7:0];
  endfunction
endpackage
package r;
  import q::*;
endpackage
module top;
endmodule
