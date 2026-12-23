module top #(parameter int N = 3)(output int o);
  function automatic int fd();
    int la [N-1:0][1:-1];
    la[0][0] = 1;
    return la[0][0];
  endfunction
  assign o = fd();
endmodule
