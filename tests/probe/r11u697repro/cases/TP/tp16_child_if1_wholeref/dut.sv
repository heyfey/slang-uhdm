module m (input logic [1:0] p, output logic [1:0] o);
  if (1) begin : g
    logic [1:0] q;
    logic [1:0] r;
    assign q = p;
    assign r = q;
    assign o = r;
  end
endmodule
module top (input logic [1:0] p, output logic [1:0] o);
  m u (.p(p), .o(o));
endmodule
