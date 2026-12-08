module top();
  function int unsigned f(input integer x);
    integer a [0:1]; for (int i = 0; i < 2; i++) a[i] = x * -3; f = a[0];
  endfunction
  localparam P = f(3);
endmodule
