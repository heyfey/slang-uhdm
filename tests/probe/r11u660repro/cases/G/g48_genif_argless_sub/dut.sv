module top(output int o);
  function automatic int f(); return 5 - 3; endfunction
  if (1) begin : g
    assign o = f();
  end
endmodule
