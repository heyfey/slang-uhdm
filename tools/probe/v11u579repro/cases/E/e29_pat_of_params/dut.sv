module dut #(parameter logic [7:0] A = 8'h12) (output logic [7:0] o);
  localparam logic [3:0][7:0] P = '{A, A + 8'd1, 8'h3D, ~A};
  assign o = P[2];
endmodule
