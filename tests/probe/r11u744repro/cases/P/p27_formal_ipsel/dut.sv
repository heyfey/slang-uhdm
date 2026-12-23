package q;
  function int h(bit [31:0] a, int k);
    h = a[k +: 8];
  endfunction
endpackage
package r;
  import q::*;
endpackage
module top;

endmodule
