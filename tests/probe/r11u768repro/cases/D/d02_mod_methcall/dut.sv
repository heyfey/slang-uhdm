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
module top;
  p::ro r;
  int k;
  initial begin
    r = new;
    k = r.lvl(p::SEV_WARN, "x");
  end
endmodule
