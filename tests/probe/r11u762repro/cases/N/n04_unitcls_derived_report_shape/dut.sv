package p;
  typedef enum bit [1:0] {SEV_INFO, SEV_WARN, SEV_ERR} sev_t;
  typedef enum {NO_ACTION, DISPLAY} act_t;
  class ro;
    function int lvl(sev_t s, string id);
      return 0;
    endfunction
    function int act(sev_t s, string id);
      return 0;
    endfunction
    function ro get_ro();
      return this;
    endfunction
  endclass
  class comp extends ro;
  endclass
endpackage
import p::*;
string label = "L";
class env extends comp;
  function void f();
    begin
      ro _l_;
      _l_ = get_ro();
      if ((_l_.lvl(SEV_INFO, label) >= 1) && (_l_.act(SEV_INFO, label) != NO_ACTION)) begin
      end
    end
  endfunction
endclass
module top;
  env e;
  initial e = new;
endmodule
