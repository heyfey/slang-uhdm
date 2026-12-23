package home;
  typedef enum logic [1:0] {
    R0,
    R1,
    R2
  } rsp_e;
  typedef enum {
    K0,
    K1
  } kind_e;
  parameter rsp_e HP = R1;
  localparam kind_e HK = K1;
  function automatic rsp_e hf(rsp_e r, kind_e k);
    return r;
  endfunction
endpackage
package mid;
  import home::*;
  class drv #(
      parameter rsp_e CP = R0
  );
    rsp_e last;
    extern task send(rsp_e r);
    extern function kind_e kind();
  endclass
  task drv::send(rsp_e r);
    last = r;
  endtask
  function kind_e drv::kind();
    return K0;
  endfunction
  parameter rsp_e MP = R2;
endpackage
package top_pkg;
  import home::*;
  import mid::*;
  class env;
    drv #(R1) d;
    extern function void cfg(kind_e k, rsp_e r = HP);
  endclass
  function void env::cfg(kind_e k, rsp_e r = HP);
  endfunction
  parameter kind_e TK = HK;
endpackage
program prog;
  import top_pkg::*;
  env e;
  initial e = new;
endprogram
module top;
  import home::*;
  import mid::MP;
  localparam rsp_e A = HP;
  localparam rsp_e B = MP;
  localparam kind_e C = top_pkg::TK;
  prog p0 ();
endmodule
