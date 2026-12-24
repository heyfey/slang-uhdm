package pa;
  function int dummy(); return 0; endfunction
endpackage
package pb;
  class K;
    int w;
    extern function int g();
    function int calc(int a); return a + 1; endfunction
  endclass
  function int calc(int a); $display(a); return a; endfunction
  function int K::g(); return calc(w); endfunction
endpackage
module top;
  import pb::*;
  K k;
  initial begin k = new; $display(k.g()); end
endmodule
