module top #(parameter bit EN = 0) (input int i, output int y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  if (EN) begin : gb
    assign y = g(i);
  end else begin : gn
    assign y = i;
  end
endmodule
