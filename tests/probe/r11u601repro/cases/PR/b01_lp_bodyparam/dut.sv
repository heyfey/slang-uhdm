// pass 601 grid PR b01_lp_bodyparam (§ paramRunFillFullWidth601); README: tools/probe/r11u601repro/README.md
module sub #(parameter int N = 1) (output logic [N-1:0][3:0] y);
  function automatic bit [N-1:0][3:0] f(int n);
    bit [N-1:0][3:0] l;
    l = '0;
    return l;
  endfunction
  parameter bit [N-1:0][3:0] P = f(N);
  assign y = P;
endmodule
module dut #(parameter int K = 3) (output logic [2:0][3:0] y1);
  sub #(.N(K)) u1(.y(y1));
endmodule
