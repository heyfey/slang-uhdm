module m #(parameter int D = 0) (input logic [1:0] p, output logic [15:0] o);
  if (D > 1) begin : g
    logic [15:0] mem [D];
    logic [1:0] q;
    assign q = p;
    assign o = mem[q];
  end
endmodule
module top (input logic [1:0] p, output logic [15:0] o);
  m #(.D(4)) u (.p(p), .o(o));
endmodule
