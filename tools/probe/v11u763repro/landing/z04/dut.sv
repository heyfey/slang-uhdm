package up;
  class q #(type T = int);
  endclass
  class rt;
    typedef q #(int) q_t;
    typedef int unsigned cnt_t;
  endclass
  class comp;
    extern function new(string name);
    extern function void build();
  endclass
  function comp::new(string name);
    rt::q_t rq;
    rt::cnt_t n;
  endfunction
  function void comp::build();
    rt::q_t bq;
  endfunction
endpackage
package ap;
  import up::*;
  class mycomp extends comp;
    function new(string name);
      super.new(name);
    endfunction
  endclass
endpackage
package bp;
  import up::*;
  int x;
endpackage
module top;
  import up::*;
  ap::mycomp c;
  initial c = new("c");
endmodule
