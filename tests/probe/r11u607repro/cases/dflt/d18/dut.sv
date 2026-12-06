module top(input int i, output int y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  if (1) begin : b
    assign y = g(i);
  end
endmodule
