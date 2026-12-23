module top(output integer o);
  function automatic integer g(input integer i);
    g = i == 0 ? 1 : 2 * g(i - 1);
  endfunction
  assign o = g(3);
endmodule
