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
