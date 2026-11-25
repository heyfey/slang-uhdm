package p;
  function automatic int f(int x);
    localparam int A = 3;
    localparam int B = 4;
    return x + A + B;
  endfunction
endpackage
module top(input int a, output int y);
  assign y = p::f(a);
endmodule
