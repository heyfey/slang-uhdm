// pass 789 grid D: d02 as a continuous assignment in a generate-for
module dut (input logic [3:0] d [5], output logic [7:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = $high(d, 2);
  end
endmodule
