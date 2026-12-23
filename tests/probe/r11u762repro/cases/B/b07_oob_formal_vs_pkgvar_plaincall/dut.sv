package p;
  class rb;
  endclass
  function void pset(int a, rb r);
  endfunction
  class obj;
    extern function void set_local(rb rsrc);
  endclass
  function void obj::set_local(rb rsrc);
    pset(1, rsrc);
  endfunction
  rb rsrc;
endpackage
module top;
  p::obj o;
  initial o = new;
endmodule
