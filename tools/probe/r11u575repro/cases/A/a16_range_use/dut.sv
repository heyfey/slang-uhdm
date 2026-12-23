// pass 575 grid A cell a16_range_use
module sub #(parameter int S = 1)();
  function automatic [2:0] F(input [2:0] d);
    F = 0;
    F[0] = d[0];
  endfunction
  localparam [2:0] C = F(3'b101);
  logic [C:0] v;
endmodule
module dut();
  sub u();
endmodule
