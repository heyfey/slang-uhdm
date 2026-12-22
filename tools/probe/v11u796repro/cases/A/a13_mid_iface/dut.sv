// v11u796 grid A: an interface var, bit
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
endpackage
interface bus;
  import up::*;
  ff_t x;
endinterface
module top;
  bus b ();
endmodule
