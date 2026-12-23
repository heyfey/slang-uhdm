module top(input int i, output int y);
  function automatic int g(int p, string q = "ab");
    return p + q.len();
  endfunction
  assign y = g(i);
endmodule
