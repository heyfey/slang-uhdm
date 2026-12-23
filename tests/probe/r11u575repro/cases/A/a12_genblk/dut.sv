// pass 575 grid A cell a12_genblk
module sub #(parameter int S = 1)();
  function automatic [2:0] F(input [2:0] d);
    F = 0;
    F[0] = d[0];
  endfunction
  if (S > 0) begin : g
    localparam [2:0] C = F(3'b101);
  end
endmodule
module dut();
  sub u();
endmodule
