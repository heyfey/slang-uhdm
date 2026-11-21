// v11u502 VS: a DPI import called from a paren-less function's local initialiser.
module top;
  import "DPI-C" function int c_f(input int a);
  function int f;
    int x = c_f(2);
    int arr [2];
    arr[0] = x;
    return arr[0];
  endfunction
  int r;
  initial r = f();
endmodule
