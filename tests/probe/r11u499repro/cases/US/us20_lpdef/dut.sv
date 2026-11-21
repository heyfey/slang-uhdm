module sub #(parameter P = 1) (output logic [15:0] o);
  assign o = P;
endmodule
module top (output logic [15:0] o);
  localparam M = 8'h12;
  localparam N = M;
  sub #(.P(N)) u(o);
endmodule
