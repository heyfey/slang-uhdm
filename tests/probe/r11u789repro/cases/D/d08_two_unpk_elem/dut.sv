// pass 789 grid D: two unpacked dimensions, `$high(d[0])` (the second unpacked one)
module dut (input logic [3:0] d [5][3], output logic [7:0] o);
  wire [7:0] w = $high(d[0]);
  assign o = w;
endmodule
