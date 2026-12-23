package p;
  class comp;
    extern function new();
  endclass
  function comp::new();
    string s;
    s = "a";
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
