module top(input logic [3:0] a, output logic [31:0] o, output logic [31:0] w);
  localparam [10:0] p = 1 << 5;
  assign o = p;
  assign w = a + p;
endmodule
