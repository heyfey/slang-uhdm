module top #(parameter int P = 7) (input int i, output int y);
  function automatic int g(int p, int q = P);
    return p + q;
  endfunction
  assign y = g(i);
endmodule
