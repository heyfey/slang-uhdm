module c #(parameter int P = 1) (output logic [8-1:0] o);
  assign o = 8'(P) - 8'd1;
endmodule
module top (output logic [8-1:0] o);
  c #(.P(255)) u(.o(o));
endmodule
