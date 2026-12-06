module top(input int i, output int y);
  function automatic integer g(integer p, integer q = 3);
    return p + q;
  endfunction
  assign y = g(i);
endmodule
