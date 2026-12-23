module dut(output int y);
  typedef int arr_t [2];
  function automatic arr_t f(int x);
    arr_t r;
    r[0] = 1;
    r[1] = 2;
    return r;
  endfunction
  localparam arr_t P = f(1);
  assign y = P[0];
endmodule
