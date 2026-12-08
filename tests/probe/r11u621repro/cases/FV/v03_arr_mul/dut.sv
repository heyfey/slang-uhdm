module top();
  function integer f(input integer x);
    integer a [0:1]; a[0] = x * 7; f = a[0];
  endfunction
  localparam P = f(3);
endmodule
