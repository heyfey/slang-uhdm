package p;
  typedef enum bit [1:0] {SEV_INFO, SEV_WARN, SEV_ERR} sev_t;
endpackage
class env #(int N = 1);
  function void f();
    p::sev_t s;
    s = p::SEV_WARN;
  endfunction
endclass
module top;
  env#(2) e;
  initial e = new;
endmodule
