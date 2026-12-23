module top(output int o);
  function automatic int fu();
    int la ['1:0];
    la[0] = 1;
    return la[0];
  endfunction
  assign o = fu();
endmodule
