module top(output logic [7:0] o);
  localparam logic [7:0] T = ~4'b0101;
  assign o = T;
endmodule
