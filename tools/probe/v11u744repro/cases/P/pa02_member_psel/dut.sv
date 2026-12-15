package q;
  typedef struct packed { logic [7:0] hi; logic [7:0] lo; } pr_t;
  function int h(bit [31:0] a);
    bit [31:0] crc1;
    pr_t pr;
    crc1 = a;
    pr = crc1[15:0];
    h = pr.lo[3:0];
  endfunction
endpackage
package r;
  import q::*;
endpackage
module top;
endmodule
