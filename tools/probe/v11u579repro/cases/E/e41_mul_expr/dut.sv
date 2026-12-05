module dut #(parameter int Q = 5) (output logic [7:0] o);
  localparam logic [1:0][7:0] P = Q * 256;
  assign o = P[1];
endmodule
