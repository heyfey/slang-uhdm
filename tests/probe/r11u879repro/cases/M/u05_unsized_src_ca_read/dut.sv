module sub #(parameter D = 'h1f) (output logic [7:0] o);
  localparam RD = D;
  assign o = RD;
endmodule
module top(output logic [7:0] o);
  sub u(o);
endmodule
