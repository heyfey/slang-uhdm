package p;
  class c;
    int v;
    extern task t();
    function void keep(c x);
    endfunction
  endclass
  task c::t();
    v = 1;
    keep(this);
  endtask
  class cfg #(type T = int);
    static function void set(T x);
    endfunction
  endclass
endpackage
module hdl_top;
  initial begin
    import p::cfg;
    cfg#(int)::set(1);
  end
endmodule
module hvl_top;
  import p::*;
  c o;
  initial begin
    o = new;
    o.t();
  end
endmodule
