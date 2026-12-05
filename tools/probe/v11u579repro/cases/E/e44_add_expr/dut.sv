module dut #(parameter logic [15:0] Q = 16'h0500) (output logic [7:0] o);
  localparam logic [1:0][7:0] P = Q + 16'h0001;
  assign o = P[1];
endmodule
