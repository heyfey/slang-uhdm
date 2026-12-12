module m #(parameter int D = 4, parameter type T = logic [15:0]) (input logic [1:0] p, output T o);
  if (D > 1) begin : g
    T [D-1:0] mem;
    logic [1:0] q;
    assign q = p;
    assign o = mem[q];
  end
endmodule
module top (input logic [1:0] p, output logic [15:0] o);
  m u (.p(p), .o(o));
endmodule
