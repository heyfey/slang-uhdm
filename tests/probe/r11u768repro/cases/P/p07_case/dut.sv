package p;
  typedef enum bit [1:0] {SEV_INFO, SEV_WARN, SEV_ERR} sev_t;
  class ro;
    function int lvl(sev_t s);
      return 0;
    endfunction
    task t(sev_t s);
    endtask
  endclass
  function int g(sev_t s);
    return 1;
  endfunction
  task automatic tk(sev_t s);
  endtask
endpackage
module top;
  p::ro r = new;
  p::sev_t s;
  int k;
  initial case (s) p::SEV_WARN: k = 1; default: k = 0; endcase
endmodule
