module top();
  function logic signed [7:0] f(input int x); f = x * 7; endfunction
  localparam P = f(1);
endmodule
