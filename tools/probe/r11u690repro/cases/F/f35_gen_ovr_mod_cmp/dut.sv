module c #(parameter bit P = 1) (output logic o);
  assign o = P;
endmodule
module top (output logic [2:0] o);
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit L = (i == 2);
    c #(.P(L)) u(.o(o[i]));
  end
endmodule
