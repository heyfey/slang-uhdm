package p;
  typedef enum bit [1:0] {SEV_INFO, SEV_WARN, SEV_ERR} sev_t;
  localparam int W = 5;
  class ro;
    function int lvl(sev_t s, string id);
      return 0;
    endfunction
    task t(sev_t s);
    endtask
  endclass
  function int g(sev_t s);
    return 1;
  endfunction
endpackage
import p::*;
class env;
  function void f();
    begin
      ro r;
      sev_t s;
      int k;
      r = new;
      case (s) p::SEV_WARN: k = 1; default: k = 0; endcase
    end
  endfunction
endclass
module top;
  env e;
  initial e = new;
endmodule
