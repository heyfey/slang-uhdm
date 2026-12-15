package q;
  function int h(int seed);
    bit [31:0] crc1;
    crc1 = 32'hffffffff;
    h = seed;
    h += ~{crc1, crc1};
  endfunction
endpackage
package r;
  import q::*;
endpackage
module top; endmodule
