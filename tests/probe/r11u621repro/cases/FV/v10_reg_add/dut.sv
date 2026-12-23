module top();
  function integer f(input integer x);
    reg [31:0] t; t = x + 1; f = t;
  endfunction
  localparam P = f(3);
endmodule
