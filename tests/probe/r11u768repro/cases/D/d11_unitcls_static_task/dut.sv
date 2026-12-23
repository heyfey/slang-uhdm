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
class env;
  static task t();
    p::sev_t s;
    s = p::SEV_ERR;
  endtask
endclass
module top;
  initial env::t();
endmodule
