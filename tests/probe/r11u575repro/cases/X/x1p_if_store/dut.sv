// pass 575 grid cell X/x1p_if_store
module dut #(parameter int N = 4)(output int y);
  function automatic int f(int x);
    int r;
    int u;
    r = 0;
    if (N > 2) r = 5; else r = 6;
    u = 7;
    return r + u;
  endfunction
  localparam int Q = f(2);
  assign y = 0;
endmodule
