package pa;
  function int calc(); $display(1); return 7; endfunction
endpackage
package pb;
  import pa::*;
  class K;
    int w;
    extern function int g();
    function int calc(); return 8; endfunction
  endclass
  function int K::g(); return calc(); endfunction
endpackage
module top;
  import pb::*;
  K k;
  initial begin k = new; $display(k.g()); end
endmodule
