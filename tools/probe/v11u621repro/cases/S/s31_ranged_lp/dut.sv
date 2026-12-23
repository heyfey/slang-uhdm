module top();
  function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
  localparam [7:0] P = f(3);
endmodule
