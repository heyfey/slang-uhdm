module top;
  function automatic int f();
    int a[$][$];
    int k;
    foreach (a[i]) k++;
    return k;
  endfunction
endmodule
