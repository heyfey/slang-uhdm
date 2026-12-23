package p;
  typedef enum {
    S0,
    S1
  } st_e;
  st_e m_st[$];
  st_e m_st2[4];
  parameter st_e POST = S1;
  function st_e get_st();
    return m_st[0];
  endfunction
  class base;
  endclass
endpackage
import p::*;
class env extends base;
endclass
module top;
  env e = new;
endmodule
