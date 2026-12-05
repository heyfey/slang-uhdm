// pass 575 grid A cell a14_nested_callee
module sub #(parameter int S = 1)();
  function automatic [2:0] F(input [2:0] d);
    F = 0;
    F[0] = d[0];
  endfunction
  function automatic [2:0] G(input [2:0] d);
    G = F(d);
  endfunction
  localparam [2:0] C = G(3'b101);
endmodule
module dut();
  sub u();
endmodule
