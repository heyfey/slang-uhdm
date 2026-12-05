// pass 575 grid cell PI/pi_dw_mp (tools/probe/r11u575repro/gen_grid.py)
interface ifc #(parameter int N = 4)();
  localparam int L = 4;
  int y;
  function automatic int f(int x);
    int r;
    int k;
    k = 0;
    r = 0;
    do begin k = k + 1; r = r + x; end while (k < N);
    return r;
  endfunction
  localparam int Q = f(2);
endinterface
module dut();
  ifc u();
endmodule
