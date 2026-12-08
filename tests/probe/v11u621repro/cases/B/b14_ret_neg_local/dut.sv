module top();
  function integer f(input integer x);
    integer t; t = x | 4; return -t;
  endfunction
  localparam P = f(3);
endmodule
