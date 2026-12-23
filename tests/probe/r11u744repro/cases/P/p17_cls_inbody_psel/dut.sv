package q;
  class c;
    function int h(bit [31:0] a);
      bit [31:0] crc1;
      crc1 = a;
      h = crc1[7:0];
    endfunction
  endclass
endpackage
package r;
  import q::*;
  class d extends c; endclass
endpackage
module top;

endmodule
