package p;
  typedef enum bit [1:0] {SEV_INFO, SEV_WARN, SEV_ERR} sev_t;
endpackage
class env;
  p::sev_t s = p::SEV_WARN;
endclass
module top;
  env e;
  initial e = new;
endmodule
