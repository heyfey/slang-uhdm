module top();
  function integer f(input integer x);
    integer t; t = -8'd1; f = t;
  endfunction
  localparam P = f(3);
endmodule
