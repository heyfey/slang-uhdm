package q;
  function int h(int seed);
    bit [31:0] crc1;
    crc1 = 32'hffffffff;
    h = seed;
    h += ~{crc1[7:0], crc1[15:8], crc1[23:16], crc1[31:24]};
  endfunction
endpackage
package r;
  import q::*;
  class k;
    function int g(); return h(1); endfunction
  endclass
endpackage
module top; endmodule
