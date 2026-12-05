// pass 575 grid cell X/x1g_fslt_store
module dut #(parameter int N = 4)(output int y);
  function automatic int f(int x);
    int r;
    int u;
    r = 0;
    for (int i = 0; i < 4; i++) r = r + x;
    u = 7;
    return r + u;
  endfunction
  if (f(2) > 3) begin : gb
    assign y = 1;
  end
endmodule
