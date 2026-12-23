// pass 789 grid D: d02 with a sized packed bound `[4'd3:0]`
module dut (input logic [4'd3:0] d [5], output logic [7:0] o);
  wire [7:0] w = $high(d, 2);
  assign o = w;
endmodule
