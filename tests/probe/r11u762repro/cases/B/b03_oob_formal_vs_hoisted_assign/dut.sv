package p;
  class rb;
  endclass
  class obj;
    rb keep;
    extern function void set_local(rb rsrc);
  endclass
  function void obj::set_local(rb rsrc);
    keep = rsrc;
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
