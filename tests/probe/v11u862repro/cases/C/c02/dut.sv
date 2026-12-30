module m(output int o);
  function automatic int f(input var int x);
    var int y;
    y = x;
    return y;
  endfunction
  assign o = f(1);
endmodule
