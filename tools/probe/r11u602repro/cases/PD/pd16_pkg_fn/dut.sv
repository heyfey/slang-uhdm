package p;
  function automatic int f(input int k);
    reg [3:0] la [1:-1];
    la[0] = 1;
    return k + la[0];
  endfunction
endpackage
module top(output int o);
  assign o = p::f(0);
endmodule
