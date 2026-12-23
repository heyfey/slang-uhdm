module top;
  function automatic int f();
    int va[2][2] = '{0:'{1, 2}, 1:'{3, 4}};
    return va[0][0];
  endfunction
endmodule
