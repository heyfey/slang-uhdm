module top(output byte o);
  assign o = get_a1();
  function automatic byte get_a1();
    int a [2] = '{0, 1};
    return a[1];
  endfunction
endmodule
