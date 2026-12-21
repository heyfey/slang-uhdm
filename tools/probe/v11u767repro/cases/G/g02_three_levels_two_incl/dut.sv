package p;
`include "abase.svh"
`include "bmid.svh"
  class clru extends bmid;
    extern virtual function size_t size();
  endclass
  function clru::size_t clru::size();
    return 3;
  endfunction
endpackage
module top;
  p::clru l;
  initial l = new;
endmodule
