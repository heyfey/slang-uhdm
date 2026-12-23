module m #(parameter int D = 0, parameter type T = logic) (input logic [1:0] p, output T o);
  if (D > 1) begin : g
    logic [D-1:0][15:0] mem;
    logic [1:0] q;
    assign q = p;
    assign o = mem[q];
  end
endmodule
module top (input logic [1:0] p, output logic [15:0] o);
  m #(.D(4), .T(logic [15:0])) u (.p(p), .o(o));
endmodule
