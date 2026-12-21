package p;
  typedef enum bit [1:0] {SEV_INFO, SEV_WARN, SEV_ERR} sev_t;
endpackage
package q;
  class c;
    function void f();
      p::sev_t s;
      s = p::SEV_WARN;
    endfunction
  endclass
endpackage
module top;
  q::c h;
  initial h = new;
endmodule
