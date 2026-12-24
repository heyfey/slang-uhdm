package pa;
  function int calc(int a); $display(a); return a; endfunction
endpackage
package pb;
  import pa::*;
  class K;
    int w;
    function int h(); return 5; endfunction
    extern function int g();
    function int calc(int a); return a + 1; endfunction
  endclass
  function int K::g(); return calc(h()); endfunction
endpackage
module top;
  import pb::*;
  K k;
  initial begin k = new; $display(k.g()); end
endmodule
