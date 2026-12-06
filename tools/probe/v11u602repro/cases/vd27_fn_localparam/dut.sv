module top(output int o);
  function automatic int fl();
    localparam int K = 3;
    int la [K-1:0];
    la[0] = 1;
    return la[0];
  endfunction
  assign o = fl();
endmodule
