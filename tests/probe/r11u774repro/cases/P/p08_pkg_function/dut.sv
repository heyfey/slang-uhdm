package up;
  typedef enum { N_NONE = 0, N_LOW = 100 } v_t;
  function automatic bit g(v_t detail);
    return (detail != N_NONE);
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  initial $display(up::g(up::N_LOW), ap::k);
endmodule
