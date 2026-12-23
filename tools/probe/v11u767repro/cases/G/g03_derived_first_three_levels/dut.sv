package p;
`include "zbase.svh"
`include "mmid.svh"
  class alru extends mmid;
    extern virtual function size_t size();
  endclass
  function alru::size_t alru::size();
    return 3;
  endfunction
endpackage
module top;
  p::alru l;
  initial l = new;
endmodule
