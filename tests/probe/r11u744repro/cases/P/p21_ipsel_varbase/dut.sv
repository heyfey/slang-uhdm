package q;
  function int h(bit [31:0] a, int k);
    bit [31:0] crc1;
    crc1 = a;
    h = crc1[k +: 8];
  endfunction
endpackage
package r;
  import q::*;
endpackage
module top;

endmodule
