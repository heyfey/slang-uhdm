package p;
  int pv;
  class c;
    int v;
    function void keep(c x);
    endfunction
    function void f();
      v = 1;
      keep(this);
    endfunction
  endclass
endpackage
module top;
  import p::c;
  c o;
  initial begin
    o = new;
    o.f();
  end
endmodule
