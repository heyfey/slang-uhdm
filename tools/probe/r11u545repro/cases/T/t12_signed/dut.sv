module top (output logic signed [7:0] o);
  localparam logic signed [7:0] T [2] = '{-8'sd3, 8'sd4};
  assign o = T[1];
endmodule
