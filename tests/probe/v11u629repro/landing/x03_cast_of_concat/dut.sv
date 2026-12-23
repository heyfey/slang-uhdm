module dut (output logic [7:0] o);
  localparam [3:0] P = 9;
  assign o = 8'({P, 4'd1}) - 8'd1;
endmodule
