package p;
  typedef enum bit [1:0] {SEV_INFO, SEV_WARN, SEV_ERR} sev_t;
  class ro;
    function int lvl(sev_t s, string id);
      return 0;
    endfunction
  endclass
endpackage
`define my_info(ID) \
  begin \
    if (r.lvl(p::SEV_INFO, ID) >= 1) begin \
    end \
  end
class env;
  p::ro r;
  function void f();
    `my_info("x")
  endfunction
endclass
module top;
  env e;
  initial e = new;
endmodule
