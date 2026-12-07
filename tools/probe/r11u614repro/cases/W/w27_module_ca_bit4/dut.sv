module top(output int y);
  function int f(bit [3:0] dg);
    return dg + 1;
  endfunction
  assign y = f(1);
endmodule
