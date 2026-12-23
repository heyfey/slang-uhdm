package p;
  localparam int N = 2;
endpackage
module top(output int o);
  function automatic int f(input int k);
    reg [3:0] la [p::N-1:0];
    la[0] = 1;
    return k + la[0];
  endfunction
  assign o = f(0);
endmodule
