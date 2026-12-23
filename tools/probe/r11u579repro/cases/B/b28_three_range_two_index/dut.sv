module dut (output logic [3:0] o, output logic [2:0][3:0] w);
  localparam logic [1:0][2:0][3:0] P = '{'{4'd1, 4'd2, 4'd3}, '{4'd4, 4'd5, 4'd6}};
  assign o = P[0][1];
  assign w = P[1];
endmodule
