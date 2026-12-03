module top;
  function int f(input int n);
    int t;
    t = n << 1;
    return t;
  endfunction
  wire [31:0] w = f(9);
endmodule
