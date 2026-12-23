module top();
  function integer f(input integer x);
    int t; t = 8'd5; f = t;
  endfunction
  localparam P = f(3);
endmodule
