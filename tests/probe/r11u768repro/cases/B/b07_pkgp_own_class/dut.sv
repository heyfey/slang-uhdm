package p;
  typedef enum bit [1:0] {SEV_INFO, SEV_WARN, SEV_ERR} sev_t;
  class c;
    function void f();
      sev_t s;
      s = p::SEV_WARN;
    endfunction
  endclass
endpackage
module top;
  p::c h;
  initial h = new;
endmodule
