module top(output int o);
  function automatic int pick(int k);
    if (k > 1) return 7;
    return 5;
  endfunction
  if (pick(2) == 7) begin : g
    assign o = 1;
  end else begin : h
    assign o = 2;
  end
endmodule
