module top(input bit i, output bit y);
  function automatic bit g(bit p, bit q = 1'b1);
    return p ^ q;
  endfunction
  assign y = g(i);
endmodule
