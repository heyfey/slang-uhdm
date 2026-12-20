module cnt (input logic [3:0] a, output logic [3:0] o);
  assign o = a | '0;
endmodule
module top (input logic [3:0] a, output logic [3:0] o);
  if (0) begin : g
    cnt u(.a(a), .o(o));
  end else begin : h
    assign o = 4'h1;
  end
endmodule
