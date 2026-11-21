module top(output logic [7:0] o);
  localparam logic [7:0] K = 8'h33;
  always_comb o = K ^ 8'hFF;
endmodule
