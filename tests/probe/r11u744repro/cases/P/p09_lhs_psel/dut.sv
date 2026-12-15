package q;
  function int h(bit [31:0] a);
    bit [31:0] crc1;
    crc1 = a;
    crc1[7:0] = 1; h = 0;
  endfunction

endpackage
package r;
  import q::*;
endpackage
module top;

endmodule
