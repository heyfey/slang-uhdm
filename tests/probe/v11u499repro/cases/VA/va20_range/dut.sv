module sub #(parameter P = 1) (output logic [15:0] o);
  logic [P-1:0] r;
  assign r = '1;
  assign o = r;
endmodule
module top (output logic [15:0] o);
  sub #(.P(8'd5)) u(o);
endmodule
