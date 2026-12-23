// a package parameter typed by a package scalar typedef; an importing package reads it in a variable's initializer
package up;
  typedef bit [3:0] ff_t;
  parameter ff_t PA = 1;
endpackage
package t;
  import up::*;
  int v = PA;
endpackage
module top;
  import up::*;
  import t::*;
endmodule
