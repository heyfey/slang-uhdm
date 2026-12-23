module dut #(parameter logic [7:0] A = 8'h12, parameter logic [7:0] B = 8'h34) (output logic [7:0] o);
  localparam logic [1:0][7:0] P = {A, B};
  assign o = P[1];
endmodule
