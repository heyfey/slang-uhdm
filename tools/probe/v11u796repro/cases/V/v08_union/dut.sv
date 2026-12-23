// v11u796 grid V: depth 2 over a packed union
package up;
  typedef union packed { bit [3:0] a; bit [3:0] b; } f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
module top;
  import up::*;
endmodule
