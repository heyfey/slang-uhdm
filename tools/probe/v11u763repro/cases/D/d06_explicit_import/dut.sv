package up;
  class q #(type T=int);
  endclass
  class rt;
    typedef q#(int) q_t;
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    rt::q_t rq;
  endfunction
endpackage
package ap;
  import up::comp;
  class mycomp extends comp;
  endclass
endpackage
module top;
  ap::mycomp c;
  initial c = new;
endmodule
