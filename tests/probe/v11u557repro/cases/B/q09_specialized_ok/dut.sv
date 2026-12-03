package p;
  class item; function int get(); return 3; endfunction endclass
  class c #(type T = int);
    int v;
    function void f();
      T t;
      t = new;
      v = t.get();
    endfunction
  endclass
endpackage
module top;
  p::c #(p::item) h;
endmodule
