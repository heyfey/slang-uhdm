package pk;
  class C;
    function automatic int f(input bit c, input int a);
      f = a;
      while (c) begin int t; t = a + 1; f = t; break; end
    endfunction
    function int g(input bit c, input int a);
      g = a;
      while (c) begin int t; t = a + 1; g = t; break; end
    endfunction
  endclass
endpackage
module top;
  pk::C h = new;
  int x;
  initial x = h.f(1, 2) + h.g(1, 2);
endmodule
