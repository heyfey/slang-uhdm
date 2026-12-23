package q;

  function int h(bit [31:0] a);
    bit [31:0] crc1;

    crc1 = a;
    for (int i = 0; i < 2; i++) h = i[3:0];
  endfunction
endpackage
package r;
  import q::*;
endpackage
module top;
endmodule
