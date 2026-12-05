// pass 575 grid A cell a07_loop_param_cond
module sub #(parameter int S = 1, parameter int HI = 2)();
  function automatic [2:0] F(input [2:0] d);
    reg [31:0] i;
    F = 0;
    for (i = 0; i + S < HI; i = i + S)
      if (S == 1) F[i] = d[i];
  endfunction
  localparam [2:0] C = F(3'b101);
endmodule
module dut();
  sub u();
endmodule
