package q;

  function int h(bit [31:0] a);
    bit [31:0] crc1;

    crc1 = a;
    case (a[1:0]) 2'd1: h = crc1[7:0]; default: h = 0; endcase
  endfunction
endpackage
package r;
  import q::*;
endpackage
module top;
endmodule
