package q;
  function int h(bit [31:0] a);
    int crc1;
    crc1 = a;
    h = crc1[7:0];
  endfunction
endpackage
package r;
  import q::*;
endpackage
module top;

endmodule
