// r11u796 grid T: a package parameter typed by a same-named typedef of another package's typedef
package p1;
  typedef bit [3:0] ff_t;
endpackage
package up;
  typedef p1::ff_t ff_t;
  parameter ff_t PA = 1;
endpackage
module top;
  import up::*;
endmodule
