module top(input logic b, input logic [3:0] n, output logic [7:0] o);
  localparam logic [7:0] A = 8'hA0;
  assign o = 8'(1'b1 ? A : 8'd0) & n[0];
endmodule
