// a package parameter typed by a plain vector type (pair of e01, typed by a typedef); an importing package does not use it
package up;
  typedef bit [3:0] ff_t;
  parameter bit [3:0] PA = 1;
endpackage
package t;
  import up::*;
endpackage
module top;
  import up::*;
  import t::*;
endmodule
