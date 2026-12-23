package p;
  class rb;
    int v;
  endclass
  function void note(rb r);
  endfunction
  class fop;
    function void set(int a, rb r);
    endfunction
    task push(rb r, rb s);
    endtask
    function int cnt(rb r);
      return 1;
    endfunction
  endclass
  class obj;
    extern task put(rb rsrc, rb other);
    extern function int get(rb rsrc);
  endclass
  task obj::put(rb rsrc, rb other);
    fop op;
    op = new;
    note(rsrc);
    op.push(other, rsrc);
    op.set(rsrc.v, other);
    void'(op.cnt(rsrc));
    $display(other);
  endtask
  function int obj::get(rb rsrc);
    fop op;
    int n;
    op = new;
    n = op.cnt(rsrc);
    op.set(n, rsrc);
    return op.cnt(rsrc);
  endfunction
  class comp;
    extern function new();
  endclass
  function comp::new();
    begin
      rb rsrc;
      rb other;
    end
  endfunction
endpackage
module top;
  p::obj o;
  p::comp c;
  initial begin
    o = new;
    c = new;
  end
endmodule
