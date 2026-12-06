module top(input int a, output int o);
  function automatic int fact(input int n);
    if (n > 1) begin int r; r = fact(n - 1); return n * r; end
    return 1;
  endfunction
  assign o = fact(a);
endmodule
