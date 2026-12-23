module m (input logic [1:0] p, input logic c, output logic [7:0] o);
  if (1) begin : g
    logic [7:0] mem [4];
    logic [7:0] dst [2];
    logic [1:0] q;
    assign mem = '{8'd1, 8'd2, 8'd3, 8'd4};
    assign q = p;
    assign dst[1] = mem[q];
    assign dst[0] = 8'd0;
    assign o = dst[1];
  end
endmodule
module top (input logic [1:0] p, input logic c, output logic [7:0] o);
  m u (.p(p), .c(c), .o(o));
endmodule
