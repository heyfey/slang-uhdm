package pa;
  function int calc(int a, int b); $display(a); return a; endfunction
endpackage
package pb;
  import pa::*;
  class K;
    int w;
    extern function int g();
    function int calc(int a, int b); return a + b; endfunction
  endclass
  function int K::g(); return calc(w, 2); endfunction
endpackage
module top;
  import pb::*;
  K k;
  initial begin k = new; $display(k.g()); end
endmodule
