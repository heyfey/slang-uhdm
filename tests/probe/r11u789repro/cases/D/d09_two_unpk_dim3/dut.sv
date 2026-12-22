// pass 789 grid D: two unpacked dimensions, `$high(d, 3)` (the packed one)
module dut (input logic [3:0] d [5][3], output logic [7:0] o);
  wire [7:0] w = $high(d, 3);
  assign o = w;
endmodule
