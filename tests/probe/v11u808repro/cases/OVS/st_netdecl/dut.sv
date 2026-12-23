module top(output logic [3:0] o);
  wire [3:0] w = 2'b11 + 2'b01;
  assign o = w;
endmodule
