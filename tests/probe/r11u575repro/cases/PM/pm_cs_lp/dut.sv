// pass 575 grid cell PM/pm_cs_lp (tools/probe/r11u575repro/gen_grid.py)
module dut #(parameter int N = 4)(output int y);
  localparam int L = 4;
  function automatic int f(int x);
    int r;
    r = 0;
    case (L) 4: r = 5; 5: r = 7; endcase
    return r;
  endfunction
  localparam int Q = f(2);
  assign y = 0;
endmodule
