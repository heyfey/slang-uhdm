module top;
  function automatic int f();
    int a[string][$];
    int k;
    foreach (a[s]) k++;
    return k;
  endfunction
endmodule
