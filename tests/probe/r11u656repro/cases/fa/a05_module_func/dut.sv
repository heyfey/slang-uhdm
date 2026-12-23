module top;
  function automatic int f(bit [31:0] n);
    return n;
  endfunction
  function automatic int g(int x);
    return f(x + 1);
  endfunction
  localparam int W = g(64);
  logic [W-1:0] v;
endmodule
