module top(output logic [31:0] o);
  localparam c = $size(logic [7:2]);
  assign o = c;
endmodule
