// pass 575 grid cell CI/ci_tn_mp (tools/probe/r11u575repro/gen_grid.py)
interface ifc #(parameter int N = 4)();
  localparam int L = 4;
  int y;
  function automatic int f(int x);
    int r;
    r = 0;
    r = (N > 2) ? 5 : 6;
    return r;
  endfunction
  assign y = f(2);
endinterface
module dut();
  ifc u();
endmodule
