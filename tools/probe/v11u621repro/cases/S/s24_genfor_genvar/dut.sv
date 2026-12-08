module top();
  function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
  for (genvar i = 1; i < 3; i++) begin : g
    localparam P = f(i);
  end
endmodule
