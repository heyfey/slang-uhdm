module sub #(parameter int W = 1) (input int i, output int y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  if (W == 1) begin : gb
    assign y = g(i);
  end else begin : gn
    assign y = g(i, 1);
  end
endmodule
module top(input int i, output int y1, output int y2);
  sub #(.W(1)) u1(.i, .y(y1));
  sub #(.W(2)) u2(.i, .y(y2));
endmodule
