module top(output logic [7:0] o);
  localparam [1:0][3:0] P = 8'h5a;
  assign o = P;
endmodule
