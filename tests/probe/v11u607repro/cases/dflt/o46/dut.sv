module sub(input int i, output int y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  assign y = g(i);
endmodule
module top #(parameter bit EN = 0) (input int i, output int y);
  if (EN) begin : gb
    sub u(.i, .y);
  end else begin : gn
    assign y = i;
  end
endmodule
