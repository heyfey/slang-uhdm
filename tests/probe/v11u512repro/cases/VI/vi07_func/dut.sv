module top();
  function automatic bit eq(bit x, bit y);
    return x <-> y;
  endfunction
  bit r = eq(1, 0);
endmodule
