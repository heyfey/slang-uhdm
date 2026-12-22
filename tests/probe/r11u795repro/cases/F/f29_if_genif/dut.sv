module top(output int o);
  function automatic int f(int n);
    if (n > 1) return 7;
    return 5;
  endfunction
  if (1) begin : g
    assign o = f(2);
  end
endmodule
