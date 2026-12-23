module c #(parameter P = 1) ();
endmodule
module top();
  function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
  c u();
  defparam u.P = f(3);
endmodule
