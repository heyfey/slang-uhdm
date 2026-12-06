// pass 601 grid PR p15_lp_defexpr_ones (§ paramRunFillFullWidth601); README: tools/probe/r11u601repro/README.md
module sub #(parameter int N = 3) (output logic [N-1:0][3:0] y);
  localparam int M = N * 1;
  function automatic bit [M-1:0][3:0] f(int n);
    bit [M-1:0][3:0] l;
    l = '1;
    return l;
  endfunction
  localparam bit [M-1:0][3:0] P = f(N);
  assign y = P;
endmodule
module dut(output logic [2:0][3:0] y1);
  sub u1(.y(y1));
endmodule
