// pass 789 grid D: d02 as the taken arm of a constant-conditioned conditional
module dut #(parameter bit P = 1) (input logic [3:0] d [5], output logic [7:0] o);
  wire [7:0] w = P ? $high(d, 2) : 8'd0;
  assign o = w;
endmodule
