package p;
  class rb;
  endclass
  class fop;
    function void set(int a, rb r);
    endfunction
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    begin
      rb rsrc;
    end
  endfunction
  class obj;
    extern function void set_local(rb rsrc);
  endclass
  function void obj::set_local(rb rsrc);
    fop op;
    op = new;
    op.set(1, rsrc);
  endfunction
endpackage
module top;
  p::obj o;
  initial o = new;
endmodule
