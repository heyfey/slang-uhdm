module top(input logic [1:0] a, output int y);
  function automatic int f(logic [1:0] x);
    localparam int T[2] = '{3, 4};
    int r;
    r = T[0] + x;
    return r;
  endfunction
  assign y = f(a);
endmodule
