// pass 789 grid D: d02 with `$low`
module dut (input logic [3:0] d [5], output logic [7:0] o);
  wire [7:0] w = $low(d, 2);
  assign o = w;
endmodule
