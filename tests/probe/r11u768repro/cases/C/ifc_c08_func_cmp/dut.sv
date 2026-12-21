package p;
  typedef enum bit [1:0] {SEV_INFO, SEV_WARN, SEV_ERR} sev_t;
  function int g(sev_t s);
    return 1;
  endfunction
endpackage
interface ifc;
  function int f(p::sev_t s);
    if (s == p::SEV_WARN) return 1;
    return 0;
  endfunction
endinterface
module top;
  ifc i();
endmodule
