package p;
  class rb;
  endclass
  function int pget(rb r);
    return 0;
  endfunction
  class obj;
    int k;
    extern function void set_local(rb rsrc);
  endclass
  function void obj::set_local(rb rsrc);
    k = pget(rsrc);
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
