module sub(input int i, output int y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  assign y = g(i);
endmodule
module top(input int i, output int y1, output int y2);
  sub u1(.i, .y(y1));
  sub u2(.i, .y(y2));
endmodule
