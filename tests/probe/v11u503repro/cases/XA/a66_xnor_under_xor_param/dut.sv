module top(output logic [7:0] o);
  localparam logic [7:0] A = 8'd1, B = 8'd2;
  assign o = (A ~^ B) ^ 8'd3;
endmodule
