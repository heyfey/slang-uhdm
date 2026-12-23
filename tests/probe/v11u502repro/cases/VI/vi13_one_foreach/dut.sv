// v11u502 VI: a single-statement body: foreach over an initialised array local.
module top;
  function int f;
    int arr [3] = '{1, 2, 3};
    foreach (arr[i]) f += arr[i];
  endfunction
  int r;
  initial r = f();
endmodule
