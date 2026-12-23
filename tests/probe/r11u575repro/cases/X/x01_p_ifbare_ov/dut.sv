// pass 575 grid cell X/x01_p_ifbare_ov
module sub #(parameter int N = 0)(output int y);
  function automatic int f(int x);
    int r;
    if (N) r = 5; else r = 6;
    return r;
  endfunction
  localparam int Q = f(2);
  assign y = Q;
endmodule
module dut(output int y);
  sub #(.N(1)) u(y);
endmodule
