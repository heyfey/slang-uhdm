module sub #(parameter P = 1) (output logic [15:0] o);
  if (P == 15) begin : g
    assign o = 1;
  end else begin : h
    assign o = 2;
  end
endmodule
module top (output logic [15:0] o);
  sub #(.P(4'hF)) u(o);
endmodule
