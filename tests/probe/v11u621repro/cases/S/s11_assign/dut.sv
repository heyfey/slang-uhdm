module top(output integer y);
  function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
  assign y = f(3);
endmodule
