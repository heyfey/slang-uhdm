// pass 789 grid D: d02 with an arithmetic packed bound `[W-1:0]`
module dut #(parameter int W = 4) (input logic [W-1:0] d [5], output logic [7:0] o);
  wire [7:0] w = $high(d, 2);
  assign o = w;
endmodule
