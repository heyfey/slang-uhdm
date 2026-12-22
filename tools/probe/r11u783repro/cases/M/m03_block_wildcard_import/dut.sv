package p;
  int pv;
  class base;
    extern function new();
  endclass
  function base::new();
    int loc;
    loc = 1;
  endfunction
  class cfg #(type T = int);
    static function void set(T v);
    endfunction
  endclass
endpackage
module hdl_top;
  initial begin
    import p::*;
    cfg#(int)::set(1);
  end
endmodule
module hvl_top;
  import p::*;
  base b;
  initial begin
    b = new;
    pv = 1;
  end
endmodule
