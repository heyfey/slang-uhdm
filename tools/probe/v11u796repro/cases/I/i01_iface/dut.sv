// v11u796 grid I: interface importer
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
interface bus;
  import up::*;
endinterface
module top;
  bus b0 ();
endmodule
