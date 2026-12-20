module top;
  function automatic int f();
    int a[string][$];
    int k;
    foreach (a[s, j]) k++;
    return k;
  endfunction
endmodule
