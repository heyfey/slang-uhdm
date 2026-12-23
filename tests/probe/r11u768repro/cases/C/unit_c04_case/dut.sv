package p;
  typedef enum bit [1:0] {SEV_INFO, SEV_WARN, SEV_ERR} sev_t;
  function int g(sev_t s);
    return 1;
  endfunction
endpackage
function int f(p::sev_t s);
  case (s) p::SEV_WARN: return 1; default: return 0; endcase
endfunction
module top;
  initial void'(f(p::SEV_INFO));
endmodule
