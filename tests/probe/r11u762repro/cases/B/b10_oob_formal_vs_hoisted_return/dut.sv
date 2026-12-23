package p;
  class rb;
  endclass
  class obj;
    extern function rb set_local(rb rsrc);
  endclass
  function rb obj::set_local(rb rsrc);
    return rsrc;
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
