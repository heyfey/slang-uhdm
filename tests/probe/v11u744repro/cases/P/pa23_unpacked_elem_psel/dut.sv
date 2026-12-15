package q;

  function int h(bit [31:0] a);
    bit [31:0] crc1;
    bit [31:0] ua [2];
    crc1 = a;
    ua[0] = crc1;
    h = ua[0][7:0];
  endfunction
endpackage
package r;
  import q::*;
endpackage
module top;
endmodule
