module mid #(parameter int W = 8) (input logic [W-1:0] d, output logic [W-1:0] q [2]);
  always_comb begin q[0] = '0; q[1] = '0; q[1][0+:W/2] = d[3:0]; end
endmodule
module dut;
  mid u ();
  mid #(.W(6)) w ();
endmodule
