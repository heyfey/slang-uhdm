// pass 789 grid D: `$right(d, 2)` of a packed range `[6:2]`
module dut (input logic [6:2] d [5], output logic [7:0] o);
  wire [7:0] w = $right(d, 2);
  assign o = w;
endmodule
