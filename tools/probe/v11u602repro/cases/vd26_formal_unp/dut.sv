module top #(parameter int N = 3)(output int o);
  int arr [N-1:0];
  function automatic int ff(input int a [N-1:0]);
    return a[0];
  endfunction
  assign arr[0] = 1;
  assign o = ff(arr);
endmodule
