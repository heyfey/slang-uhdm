package p;
  class comp;
    extern function void f();
  endclass
  function void comp::f();
    bit found;
    found = 1'b1;
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
