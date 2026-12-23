module m (input logic [1:0] p, input logic c, output logic [7:0] o);
  function automatic logic [1:0] inv(input logic [1:0] a);
    return ~a;
  endfunction
  if (1) begin : g
    logic [7:0] mem [4];
    logic [1:0] q;
    assign mem = '{8'd1, 8'd2, 8'd3, 8'd4};
    assign q = p;
    assign o = mem[inv(q)];
  end
endmodule
module top (input logic [1:0] p, input logic c, output logic [7:0] o);
  m u (.p(p), .c(c), .o(o));
endmodule
