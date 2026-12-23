package p;
  typedef enum bit [1:0] {SEV_INFO, SEV_WARN, SEV_ERR} sev_t;
  function int g(sev_t s);
    return 1;
  endfunction
endpackage
interface ifc;
  int k;
  initial k = p::g(p::SEV_WARN);
endinterface
module top;
  ifc i();
endmodule
