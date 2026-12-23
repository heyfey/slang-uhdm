module sub(output int o);
  function automatic int f(int a, int b); return a + b; endfunction
  assign o = f(1, 3);
endmodule
module top(output int o);
  if (1) begin : g
    sub u(.o(o));
  end
endmodule
