package p;
  function int f(); return 1; endfunction
endpackage
module top;
  import p::*;
  int x;
  if (1) begin : b
    initial x = f();
    function int f(); return 2; endfunction
  end
endmodule
