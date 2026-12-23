package q;

  function int h(bit [31:0] a);
    bit [31:0] crc1;
    static bit [31:0] s;
    crc1 = a;
    s = crc1;
    h = s[7:0];
  endfunction
endpackage
package r;
  import q::*;
endpackage
module top;
endmodule
