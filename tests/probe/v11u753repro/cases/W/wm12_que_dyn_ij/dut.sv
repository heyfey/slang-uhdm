module top;
  function automatic int f();
    string a[$][];
    int k;
    foreach (a[i, j]) k++;
    return k;
  endfunction
endmodule
