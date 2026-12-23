package p;
  class c;
    process m;
    extern function process gp();
  endclass
  function process c::gp();
    return this.m;
  endfunction
endpackage
module top; endmodule
