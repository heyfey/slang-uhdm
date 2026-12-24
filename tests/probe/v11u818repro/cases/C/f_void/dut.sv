package pa;
  function void calc(int a); $display(a); endfunction
endpackage
package pb;
  import pa::*;
  class K;
    int w;
    extern function int g();
    function void calc(int a); w = a; endfunction
  endclass
  function int K::g(); calc(w); return w; endfunction
endpackage
module top;
  import pb::*;
  K k;
  initial begin k = new; $display(k.g()); end
endmodule
