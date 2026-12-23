package p;
  typedef enum bit [1:0] {SEV_INFO, SEV_WARN, SEV_ERR} sev_t;
  class ro;
    function int lvl(sev_t s, string id);
      return 0;
    endfunction
  endclass
endpackage
import p::*;
class env;
  function void f();
    begin
      ro r;
      r = new;
      if ((r.lvl(SEV_INFO, "x") >= 1) && (r.lvl(SEV_INFO, "x") != 3)) begin
      end
    end
  endfunction
endclass
module top;
  env e;
  initial e = new;
endmodule
