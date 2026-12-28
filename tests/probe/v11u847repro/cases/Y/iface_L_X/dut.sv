package pk;
  typedef logic t_t;
endpackage
package px;
  import pk::*;
  export pk::t_t;
endpackage
interface ifc;
  px::t_t dv;
endinterface
module top;
  ifc u();
endmodule
