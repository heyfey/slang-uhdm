package p;
  typedef enum bit [1:0] {SEV_INFO, SEV_WARN, SEV_ERR} sev_t;
  function int g(sev_t s);
    return 1;
  endfunction
endpackage
function p::sev_t f();
  return p::SEV_WARN;
endfunction
module top;
  initial void'(f());
endmodule
