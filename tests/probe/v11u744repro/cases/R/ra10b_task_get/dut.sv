package q;
  class qq #(type T = int); T v[$];
    function T get(int i); return v[i]; endfunction
    function T get2(int i, int j); return v[i+j]; endfunction
    static function int sget(int i); return i; endfunction
    task put(int i); v.push_back(i); endtask
  endclass
  class c;
    qq#(int) own;
    extern task f();
    function int g(int i); return i; endfunction
  endclass
  task c::f();
    qq#(int) rq;
    int r;

    for (int i = 0; i < 2; i++) begin
      r = rq.get(i);
    end
  endtask
endpackage
package r;
  import q::*;
  class d extends c; endclass
endpackage
module top; endmodule
