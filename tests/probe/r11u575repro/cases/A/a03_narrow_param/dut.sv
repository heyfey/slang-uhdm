// pass 575 grid A cell a03_narrow_param
module sub #(parameter int S = 1)();
  function automatic [2:0] F(input [2:0] d);
    F = 0;
    F[0] = d[0];
  endfunction
  localparam [1:0] C = F(3'b101);
endmodule
module dut();
  sub u();
endmodule
