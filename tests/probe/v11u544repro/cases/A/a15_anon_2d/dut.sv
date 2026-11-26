module dut (output logic [7:0] o);
  wire [7:0] u [2][2];
  assign u = '{'{8'd1, 8'd2}, '{8'd3, 8'd4}};
  assign o = u[1][0];
endmodule
