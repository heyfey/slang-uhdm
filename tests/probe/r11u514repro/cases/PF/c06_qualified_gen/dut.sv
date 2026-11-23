package p;
  function int f(); return 1; endfunction
endpackage
module top;
  int x;
  if (1) begin : b
    initial x = p::f();
  end
endmodule
