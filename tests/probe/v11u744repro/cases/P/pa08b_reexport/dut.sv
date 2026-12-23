package q;

  function int h(bit [31:0] a);
    bit [31:0] crc1;

    crc1 = a;
    h = crc1[7:0];
  endfunction
endpackage
package r;
  import q::*;
  export q::*;
endpackage
package s;
  import r::*;
endpackage
module top;
endmodule
