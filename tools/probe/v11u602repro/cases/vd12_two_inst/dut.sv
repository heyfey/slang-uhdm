module sub #(parameter int N = 2)(output int o);
  function automatic int fn();
    int la [N-1:0];
    la[0] = N;
    return la[0];
  endfunction
  assign o = fn();
endmodule
module top(output int o1, output int o2);
  sub #(.N(2)) a(.o(o1));
  sub #(.N(3)) b(.o(o2));
endmodule
