package p;
  typedef enum bit [1:0] {SEV_INFO, SEV_WARN, SEV_ERR} sev_t;
  class ro;
    function int lvl(sev_t s, string id);
      return 0;
    endfunction
  endclass
  task automatic tk(sev_t s);
  endtask
endpackage
class env #(type T = int);
  function void f();
    p::ro r;
    int k;
    r = new;
    k = r.lvl(p::SEV_WARN, "x");
  endfunction
endclass
module top;
  env#(byte) e;
  initial e = new;
endmodule
