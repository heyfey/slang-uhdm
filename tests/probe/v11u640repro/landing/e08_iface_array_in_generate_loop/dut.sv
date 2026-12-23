interface itf #(parameter int W = 99) (); logic [W-1:0] a; endinterface
module dut #(parameter int W = 8) ();
  for (genvar i = 0; i < 2; i++) begin : g itf #(.W(W + i)) u (); end
endmodule
