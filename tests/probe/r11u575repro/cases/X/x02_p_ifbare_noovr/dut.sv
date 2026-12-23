// pass 575 grid cell X/x02_p_ifbare_noovr
module dut #(parameter int N = 1)(output int y);
  function automatic int f(int x);
    int r;
    if (N) r = 5; else r = 6;
    return r;
  endfunction
  localparam int Q = f(2);
  assign y = 0;
endmodule
