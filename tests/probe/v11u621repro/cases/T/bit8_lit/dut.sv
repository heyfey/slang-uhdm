module top();
  function integer f(input integer x);
    bit [7:0] t; t = 5; f = t;
  endfunction
  localparam P = f(3);
endmodule
