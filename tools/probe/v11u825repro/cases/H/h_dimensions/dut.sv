module top(output logic [31:0] o);
  localparam int P = $dimensions(logic [3:0]);
  assign o = P;
endmodule
