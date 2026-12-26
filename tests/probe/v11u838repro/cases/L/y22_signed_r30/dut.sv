module top(output logic [31:0] o);
  localparam signed [3:0] p = -2;
  assign o = p;
endmodule
