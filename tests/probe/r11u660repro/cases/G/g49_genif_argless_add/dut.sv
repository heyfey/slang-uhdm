module top(output int o);
  function automatic int f(); return 1 + 3; endfunction
  if (1) begin : g
    assign o = f();
  end
endmodule
