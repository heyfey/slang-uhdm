package q;

  function int h(bit [31:0] a);
    bit [31:0] crc1;

    crc1 = a;
    h = 0;
    h[3:0] = crc1[3];
  endfunction
endpackage
package r;
  import q::*;
endpackage
module top;
endmodule
