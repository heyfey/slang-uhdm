module top();
  function automatic int f(int x);
    return (x <<= 1);
  endfunction
  int r = f(3);
endmodule
