module sub #(parameter int Q = 1) (output int o);
  assign o = Q;
endmodule
module top(output int o);
  function automatic int pick(int k);
    if (k > 1) return 7;
    return 5;
  endfunction
  sub #(.Q(pick(2))) u (.o(o));
endmodule
