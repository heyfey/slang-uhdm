package p;
  function int f(); return 1; endfunction
endpackage
module top;
  import p::*;
  int x;
  if (1) begin : b
    assign x = f();
  end
endmodule
