// pass 789 grid D: d02 with `$size` (not a bound query; equal before and after the law)
module dut (input logic [3:0] d [5], output logic [7:0] o);
  wire [7:0] w = $size(d, 2);
  assign o = w;
endmodule
