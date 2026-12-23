module top(output int o);
  function automatic int f(int n);
    if (n > 1) return 7;
    else return 5;
  endfunction
  assign o = f(2);
endmodule
