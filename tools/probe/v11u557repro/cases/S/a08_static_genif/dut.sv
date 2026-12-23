module top(output int y);
  function int f(input int n);
    int t;
    t = n - 1;
    return t;
  endfunction
  if (f(3) == 2) begin : g
    assign y = 1;
  end else begin : h
    assign y = 0;
  end
endmodule
