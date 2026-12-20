package p;
  class comp;
    int found;
    extern function new();
    function void g(); found = 2; endfunction
  endclass
  function comp::new();
    bit found;
    found = 1'b1;
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
