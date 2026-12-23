module top(output int y);
  function int f(logic [3:0] dg);
    return dg + 1;
  endfunction
  assign y = f(8'h1);
endmodule
