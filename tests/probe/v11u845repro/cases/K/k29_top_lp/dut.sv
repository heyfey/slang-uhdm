module sub #(parameter integer N = 2) (output logic [31:0] o);
  assign o = 0;
endmodule

module top(output logic [31:0] o);
  localparam integer Y = (1 == 1) ? 3 - 1 : 0;
  assign o = Y;
endmodule
