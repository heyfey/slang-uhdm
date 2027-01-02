module top(input a, output b);
  function integer f; input x; f = 1; endfunction
  assign #(f(a)) b = a;
endmodule
