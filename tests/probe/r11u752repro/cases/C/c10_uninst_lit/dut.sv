module cnt (output logic [3:0] o);
  logic [3:0] f;
  assign f = 4'h0;
  assign o = f;
endmodule
module top (output logic [3:0] o);
  if (0) begin : g
    cnt u(.o(o));
  end else begin : h
    assign o = 4'h1;
  end
endmodule
