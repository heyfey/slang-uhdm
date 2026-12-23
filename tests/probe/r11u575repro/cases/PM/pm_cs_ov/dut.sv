// pass 575 grid cell PM/pm_cs_ov (tools/probe/r11u575repro/gen_grid.py)
module sub #(parameter int N = 4)(output int y);
  localparam int L = 4;
  function automatic int f(int x);
    int r;
    r = 0;
    case (N) 4: r = 5; 5: r = 7; endcase
    return r;
  endfunction
  localparam int Q = f(2);
  assign y = 0;
endmodule
module dut(output int y);
  sub #(.N(5)) u(y);
endmodule
