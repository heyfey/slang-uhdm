package p;
  typedef enum bit [1:0] {SEV_INFO, SEV_WARN, SEV_ERR} sev_t;
endpackage
class env;
  extern function void f();
endclass
function void env::f();
  p::sev_t s;
  s = p::SEV_WARN;
endfunction
module top;
  env e;
  initial e = new;
endmodule
