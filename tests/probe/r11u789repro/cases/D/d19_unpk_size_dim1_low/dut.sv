// pass 789 grid D: d01 with `$low(d, 1)`
module dut (input logic [3:0] d [5], output logic [7:0] o);
  wire [7:0] w = $low(d, 1);
  assign o = w;
endmodule
