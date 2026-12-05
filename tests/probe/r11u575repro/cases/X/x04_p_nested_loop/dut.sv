// pass 575 grid cell X/x04_p_nested_loop
module dut #(parameter int N = 4)(output int y);
  function automatic int g(int x);
    int s;
    s = 0;
    for (int i = 0; i < N; i++) s = s + x;
    return s;
  endfunction
  function automatic int f(int x);
    int r;
    r = g(x);
    return r;
  endfunction
  localparam int Q = f(2);
  assign y = 0;
endmodule
