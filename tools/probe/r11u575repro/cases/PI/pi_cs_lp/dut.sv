// pass 575 grid cell PI/pi_cs_lp (tools/probe/r11u575repro/gen_grid.py)
interface ifc #(parameter int N = 4)();
  localparam int L = 4;
  int y;
  function automatic int f(int x);
    int r;
    r = 0;
    case (L) 4: r = 5; 5: r = 7; endcase
    return r;
  endfunction
  localparam int Q = f(2);
endinterface
module dut();
  ifc u();
endmodule
