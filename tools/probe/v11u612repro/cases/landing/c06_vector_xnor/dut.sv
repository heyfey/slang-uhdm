module dut #(parameter logic [7:0] A8 = 8'h3c, parameter logic [7:0] B8 = 8'h0f) (output logic [7:0] o);
  localparam logic [7:0] X = A8 ~^ B8;
  assign o = X;
endmodule
