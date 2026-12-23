module m (input logic [1:0] p, input logic c, output logic [7:0] o);
  typedef enum logic [1:0] { A, B, C, D } e_t;
  if (1) begin : g
    logic [7:0] mem [4];
    e_t e;
    assign mem = '{8'd1, 8'd2, 8'd3, 8'd4};
    assign e = e_t'(p);
    assign o = mem[e];
  end
endmodule
module top (input logic [1:0] p, input logic c, output logic [7:0] o);
  m u (.p(p), .c(c), .o(o));
endmodule
