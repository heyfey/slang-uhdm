module m (input logic [1:0] p, input logic c, output logic [7:0] o);
  if (1) begin : g
    logic [7:0] mem [4];
    int iv;
    assign mem = '{8'd1, 8'd2, 8'd3, 8'd4};
    assign iv = int'(p);
    assign o = mem[iv];
  end
endmodule
module top (input logic [1:0] p, input logic c, output logic [7:0] o);
  m u (.p(p), .c(c), .o(o));
endmodule
