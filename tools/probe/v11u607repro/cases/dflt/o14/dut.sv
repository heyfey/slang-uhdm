module top(input int i, output int y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  if (g(1) == 4) begin : gb
    assign y = i;
  end
endmodule
