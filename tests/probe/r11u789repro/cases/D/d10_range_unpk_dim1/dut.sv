// pass 789 grid D: an unpacked range `[1:5]`, `$high(d, 1)`
module dut (input logic [3:0] d [1:5], output logic [7:0] o);
  wire [7:0] w = $high(d, 1);
  assign o = w;
endmodule
