module dut #(parameter bit C = 1) (output logic [7:0] o);
  localparam logic [3:0][7:0] P = C ? '{8'h1F, 8'h2E, 8'h3D, 8'h4C} : 32'h0;
  assign o = P[1];
endmodule
