module top;
  function integer f(input integer x);
    int t;
    t = x * 5;
    f = t & 7;
  endfunction
  localparam P = f(3);
  logic [P:0] v;
endmodule
