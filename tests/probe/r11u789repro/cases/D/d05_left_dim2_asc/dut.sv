// pass 789 grid D: `$left(d, 2)` of an ascending packed range `[2:6]`
module dut (input logic [2:6] d [5], output logic [7:0] o);
  wire [7:0] w = $left(d, 2);
  assign o = w;
endmodule
