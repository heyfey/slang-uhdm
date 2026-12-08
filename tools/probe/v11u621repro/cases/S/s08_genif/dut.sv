module top();
  function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
  if (f(3) > 2) begin : g
    localparam Q = 1;
  end
endmodule
