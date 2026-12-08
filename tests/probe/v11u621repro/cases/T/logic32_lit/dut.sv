module top();
  function integer f(input integer x);
    logic [31:0] t; t = 5; f = t;
  endfunction
  localparam P = f(3);
endmodule
