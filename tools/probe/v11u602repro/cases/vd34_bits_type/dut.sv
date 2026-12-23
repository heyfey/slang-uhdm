module top(output int o);
  function automatic int fb();
    int la [$bits(logic [3:0])-1:0];
    la[0] = 1;
    return la[0];
  endfunction
  assign o = fb();
endmodule
