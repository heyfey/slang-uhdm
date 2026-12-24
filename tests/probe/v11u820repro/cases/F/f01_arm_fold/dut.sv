module top (output int o);
  function automatic int g(int i);
    return (i == 0) ? 1 : 2;
  endfunction
  assign o = g(0);
endmodule
