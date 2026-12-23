package up;
  class q #(type T=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    q#(int) rq;
  endfunction
endpackage
package ap;
  import up::*;
  class mycomp extends comp;
  endclass
endpackage
module top;
  ap::mycomp c;
  initial c = new;
endmodule
