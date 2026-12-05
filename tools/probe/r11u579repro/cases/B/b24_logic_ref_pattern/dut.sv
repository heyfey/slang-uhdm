module dut (output logic [7:0] o);
  localparam logic [1:0][7:0] Q = '{8'd3, 8'd4};
  localparam logic [1:0][7:0] P = Q;
  assign o = P[1];
endmodule
