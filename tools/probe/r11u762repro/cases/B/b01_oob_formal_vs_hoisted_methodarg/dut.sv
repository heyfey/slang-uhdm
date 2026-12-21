package p;
  class rb;
  endclass
  class fop;
    function void set(int a, rb r);
    endfunction
  endclass
  class obj;
    extern function void set_local(rb rsrc);
  endclass
  function void obj::set_local(rb rsrc);
    if (rsrc == null) begin
      return;
    end
    else begin
      begin
        fop op;
        op = new;
        op.set(1, rsrc);
      end
    end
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
