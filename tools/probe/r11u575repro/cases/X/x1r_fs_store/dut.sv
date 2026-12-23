// pass 575 grid cell X/x1r_fs_store
module dut #(parameter int N = 4)(output int y);
  function automatic int f(int x);
    int r;
    int u;
    r = 0;
    for (int i = 0; i < N; i++) r = r + x;
    u = 7;
    return r + u;
  endfunction
  logic [f(2):0] v;
  assign y = 0;
endmodule
