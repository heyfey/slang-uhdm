module dut #(parameter int Q = 32'h11223344) (output logic [7:0] o);
  localparam logic [1:0][1:0][7:0] P = Q;
  assign o = P[1][0];
endmodule
