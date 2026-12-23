package pk;
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
endpackage
module sub #(parameter int P = pk::g(1)) (output int y);
  assign y = P;
endmodule
module top(output int y);
  sub u(.y);
endmodule
