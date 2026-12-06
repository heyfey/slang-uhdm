// pass 601 grid PR p02_lp_ov3_ov5 (§ paramRunFillFullWidth601); README: tools/probe/r11u601repro/README.md
module sub #(parameter int N = 1) (output logic [N-1:0][3:0] y);
  function automatic bit [N-1:0][3:0] f(int n);
    bit [N-1:0][3:0] l;
    l = '0;
    return l;
  endfunction
  localparam bit [N-1:0][3:0] P = f(N);
  assign y = P;
endmodule
module dut(output logic [2:0][3:0] y1, output logic [4:0][3:0] y2);
  sub #(.N(3)) u1(.y(y1));
  sub #(.N(5)) u2(.y(y2));
endmodule
