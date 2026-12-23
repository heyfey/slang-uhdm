module dut #(parameter logic [31:0] Q = 32'h11223344) (output logic [7:0] o);
  localparam logic [3:0][7:0] P = Q;
  assign o = P[2];
endmodule
