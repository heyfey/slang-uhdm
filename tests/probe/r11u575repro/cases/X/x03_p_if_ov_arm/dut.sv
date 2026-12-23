// pass 575 grid cell X/x03_p_if_ov_arm
module sub #(parameter int N = 1)(output int y);
  function automatic int f(int x);
    int r;
    if (N > 2) r = 5; else r = 6;
    return r;
  endfunction
  localparam int Q = f(2);
  assign y = 0;
endmodule
module dut(output int y);
  sub #(.N(5)) u(y);
endmodule
