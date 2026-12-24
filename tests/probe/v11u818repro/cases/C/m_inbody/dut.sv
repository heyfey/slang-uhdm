package pa;
  function int calc(int a); $display(a); return a; endfunction
endpackage
package pb;
  import pa::*;
  class K;
    int w;
    function int g(); return calc(w); endfunction
    function int calc(int a); return a + 1; endfunction
  endclass
endpackage
module top;
  import pb::*;
  K k;
  initial begin k = new; $display(k.g()); end
endmodule
