package q;
  parameter bit [31:0] P = 5;
  function int h(bit [31:0] a);
    bit [31:0] crc1;

    crc1 = a;
    h = P[7:0];
  endfunction
endpackage
package r;
  import q::*;
endpackage
module top;
endmodule
