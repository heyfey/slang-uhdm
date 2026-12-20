module top;
  function automatic int f();
    int a[$][2];
    int k;
    foreach (a[i, j]) k++;
    return k;
  endfunction
endmodule
