package p;
  int v;
  int w;
  class k; int n; function int get(); return n; endfunction endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    k cs;
    cs = new;
  endfunction
  function void init(k cs);
    if (cs == null) begin
      cs = new;
    end else begin
      if (cs.get() == 1) cs.n = 2;
    end
  endfunction
endpackage
module top;
  import p::*;
endmodule
