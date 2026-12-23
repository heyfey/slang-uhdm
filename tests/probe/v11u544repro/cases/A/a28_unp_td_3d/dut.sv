module dut (output logic [3:0] o);
  typedef logic [3:0] cube_t [2][2][2];
  cube_t c;
  assign c = '{'{'{4'd1, 4'd2}, '{4'd3, 4'd4}}, '{'{4'd5, 4'd6}, '{4'd7, 4'd8}}};
  assign o = c[1][1][1];
endmodule
