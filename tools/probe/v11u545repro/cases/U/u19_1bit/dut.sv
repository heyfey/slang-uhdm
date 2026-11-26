module top (output logic o);
  localparam logic T [3] = '{1'b1, 1'b0, 1'B1};
  assign o = T[2];
endmodule
