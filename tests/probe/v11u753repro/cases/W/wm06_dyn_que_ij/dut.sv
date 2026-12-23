module top;
  function automatic int f();
    int a[][$];
    int k;
    foreach (a[i, j]) k++;
    return k;
  endfunction
endmodule
