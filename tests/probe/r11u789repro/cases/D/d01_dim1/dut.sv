// pass 789 grid D: a net declaration's `$high(d, 1)` of an unpacked-array port (the first, unpacked dimension)
module dut (input logic [3:0] d [5], output logic [7:0] o);
  wire [7:0] w = $high(d, 1);
  assign o = w;
endmodule
