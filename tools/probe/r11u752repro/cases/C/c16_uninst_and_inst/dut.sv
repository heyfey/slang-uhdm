module cnt (output logic [3:0] o);
  logic [3:0] f;
  assign f = '0;
  assign o = f;
endmodule
module top (output logic [3:0] o, output logic [3:0] p);
  if (0) begin : g
    cnt u(.o(o));
  end else begin : h
    assign o = 4'h1;
  end
  cnt v(.o(p));
endmodule
