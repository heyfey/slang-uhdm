module top;
  function automatic int f();
    int a[2][3][$];
    return $size(a);
  endfunction
  int r;
  initial r = f();
endmodule
