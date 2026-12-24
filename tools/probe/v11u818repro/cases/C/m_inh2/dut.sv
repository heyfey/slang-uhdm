package pa;
  function int calc(int a); $display(a); return a; endfunction
endpackage
package pb;
  import pa::*;
  class KA;
    function int calc(int a); return a + 1; endfunction
  endclass
  class KB extends KA;
  endclass
  class K extends KB;
    int w;
    extern function int g();
  endclass
  function int K::g(); return calc(w); endfunction
endpackage
module top;
  import pb::*;
  K k;
  initial begin k = new; $display(k.g()); end
endmodule
