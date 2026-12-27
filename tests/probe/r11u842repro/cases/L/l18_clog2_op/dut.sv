module top(input logic [7:0] b, output logic [7:0] o);
  localparam logic [7:0] A = 8'hA0;
  assign o = $countones(A + b);
endmodule
