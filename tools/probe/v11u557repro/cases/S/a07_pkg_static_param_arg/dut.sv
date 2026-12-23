package p;
  function int g(input int n);
    int acc;
    acc = 0;
    repeat (n) acc = acc + 3;
    return acc;
  endfunction
endpackage
module top #(parameter int W = 4) (output int y);
  import p::*;
  assign y = g(W);
endmodule
