package cfg_pkg;
  parameter logic [1:0][1:0][7:0] LUT = {8'h11, 8'h22, 8'h33, 8'h44};
endpackage
module top(output logic [1:0][15:0] q);
  for (genvar gi = 0; gi < 2; gi++) begin : g_row
    assign q[gi] = cfg_pkg::LUT[gi];
  end
endmodule
