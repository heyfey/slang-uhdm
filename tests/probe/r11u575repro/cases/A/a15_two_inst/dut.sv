// pass 575 grid A cell a15_two_inst
module sub #(parameter int S = 1)();
  function automatic [2:0] F(input [2:0] d);
    F = 0;
    if (S == 1) F[0] = d[0];
  endfunction
  localparam [2:0] C = F(3'b101);
endmodule
module dut();
  sub #(.S(1)) u1();
  sub #(.S(2)) u2();
endmodule
