module sub #(parameter P = 1) (output logic [15:0] o);
  assign o = P;
endmodule
module top (output logic [15:0] o);
  sub #(8'h34) u(o);
endmodule
