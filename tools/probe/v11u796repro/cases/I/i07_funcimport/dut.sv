// v11u796 grid I: a function-body import
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
module top;
  function automatic int f();
    import up::*;
    return PA;
  endfunction
  int x;
  assign x = f();
endmodule
