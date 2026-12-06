module top #(parameter int N = 3)(output int o);
  typedef int arr_t [N-1:0];
  function automatic int ft();
    arr_t la;
    la[0] = 1;
    return la[0];
  endfunction
  assign o = ft();
endmodule
