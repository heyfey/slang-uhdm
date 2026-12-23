module top();
  function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
  parameter int P = f(3);
endmodule
