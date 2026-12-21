package p;
  class rb;
  endclass
  function void pset(int a, rb r);
  endfunction
  function void set_local(rb rsrc);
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
  p::comp o;
  initial o = new;
endmodule
