package p;
  class rb;
    int v;
  endclass
  function void pset(int a, rb r);
  endfunction
  function int pget(rb r);
    return 1;
  endfunction
  function rb fpass(rb r);
    return r;
  endfunction
  task tset(rb r);
  endtask
  class fop;
    function void set(int a, rb r);
    endfunction
    function int cnt(rb r);
      return 1;
    endfunction
    static function void sset(rb r);
    endfunction
    function new(rb r = null);
    endfunction
  endclass
  class base;
    function void bset(rb r);
    endfunction
  endclass
  class obj extends base;
    int k;
    extern task set_local(rb rsrc);
  endclass
  task obj::set_local(rb rsrc);
    fop op;
    op = new;
    case (pget(rsrc)) 1: k = 0; default: k = 1; endcase
  endtask
  class comp;
    extern function new();
  endclass
  function comp::new();
    begin
      rb rsrc;
    end
  endfunction
endpackage
module top;
  p::obj o;
  initial o = new;
endmodule
