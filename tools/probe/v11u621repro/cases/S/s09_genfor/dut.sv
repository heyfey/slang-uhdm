module top();
  function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
  for (genvar i = 0; i < f(1); i++) begin : g
    localparam Q = i;
  end
endmodule
