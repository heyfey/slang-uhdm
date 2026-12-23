// pass 575 grid cell PI/pi_rp_mp (tools/probe/r11u575repro/gen_grid.py)
interface ifc #(parameter int N = 4)();
  localparam int L = 4;
  int y;
  function automatic int f(int x);
    int r;
    r = 0;
    repeat (N) r = r + x;
    return r;
  endfunction
  localparam int Q = f(2);
endinterface
module dut();
  ifc u();
endmodule
