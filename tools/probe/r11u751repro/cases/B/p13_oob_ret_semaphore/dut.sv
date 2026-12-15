package p;
  class c;
    semaphore m;
    extern function semaphore gs();
  endclass
  function semaphore c::gs();
    return this.m;
  endfunction
endpackage
module top; endmodule
