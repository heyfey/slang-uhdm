package cfg_pkg;
  parameter logic [3:0][7:0] LUT = {8'hA1, 8'hB2, 8'hC3, 8'hD4};
endpackage
module top(output logic [3:0][7:0] q);
  for (genvar gi = 0; gi < 4; gi++) begin : g_lane
    assign q[gi] = cfg_pkg::LUT[gi];
  end
endmodule
