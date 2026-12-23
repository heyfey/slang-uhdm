module top();
  function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
  logic [f(3):0] w;
endmodule
