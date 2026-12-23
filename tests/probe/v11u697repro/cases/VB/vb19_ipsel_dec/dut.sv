module m (input logic [1:0] p, input logic c, output logic [7:0] o);
  if (1) begin : g
    logic [15:0] vec;
    logic [2:0] q;
    assign vec = {8'hA5, 6'b0, p};
    assign q = {p, c};
    assign o = vec[q + 7 -: 8];
  end
endmodule
module top (input logic [1:0] p, input logic c, output logic [7:0] o);
  m u (.p(p), .c(c), .o(o));
endmodule
