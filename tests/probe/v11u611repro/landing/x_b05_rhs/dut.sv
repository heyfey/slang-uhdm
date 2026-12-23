module mid #(parameter int W = 8) (input logic [W-1:0] d [2], output logic [W/2-1:0] o);
  assign o = d[1][0+:W/2];
endmodule
module dut;
  mid u ();
  mid #(.W(6)) w ();
endmodule
