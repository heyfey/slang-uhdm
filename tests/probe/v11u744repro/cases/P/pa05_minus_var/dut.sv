package q;

  function int h(bit [31:0] a);
    bit [31:0] crc1;
    int k;
    crc1 = a;
    k = 8;
    h = crc1[k -: 8];
  endfunction
endpackage
package r;
  import q::*;
endpackage
module top;
endmodule
