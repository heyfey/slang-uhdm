// pass 789 grid D: d02 with the dimension a localparam `2`
module dut (input logic [3:0] d [5], output logic [7:0] o);
  localparam int K = 2;
  wire [7:0] w = $high(d, K);
  assign o = w;
endmodule
