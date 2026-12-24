module top(output logic [31:0] o);
  localparam int P = $size(logic signed [3:0][1:0]);
  assign o = P;
endmodule
