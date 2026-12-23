module top(output int o);
  function automatic int fp();
    int la [(2):0];
    la[0] = 1;
    return la[0];
  endfunction
  assign o = fp();
endmodule
