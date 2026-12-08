module top();
  function integer f(input integer x);
    integer a [0:1]; a[1] = x * 7; return a[1];
  endfunction
  localparam P = f(3);
endmodule
