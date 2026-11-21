module top(output logic [7:0] o);
  localparam logic [7:0] L [3] = '{8'd17, 8'd34, 8'd51};
  assign o = {L[1][3:0] ^ 4'd1, 4'd0};
endmodule
