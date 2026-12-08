function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
module top();
  localparam P = f(3);
endmodule
