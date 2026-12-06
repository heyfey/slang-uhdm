module top #(parameter int N = 3)(output int o);
  localparam int A [2] = '{1, 2};
  function automatic int fx();
    int la [$size(A):0];
    la[0] = 1;
    return la[0];
  endfunction
  assign o = fx();
endmodule
