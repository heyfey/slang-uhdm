module leaf (output logic [3:0] o);
  logic [3:0] f;
  assign f = '0;
  assign o = f;
endmodule
module mid (output logic [3:0] o);
  leaf l(.o(o));
endmodule
module top (output logic [3:0] o);
  if (0) begin : g
    mid u(.o(o));
  end else begin : h
    assign o = 4'h1;
  end
endmodule
