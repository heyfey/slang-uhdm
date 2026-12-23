module m #(parameter int D = 0, parameter type T = logic) (input logic [1:0] p, output T o);
  if (D > 1) begin : g
    T [D-1:0] mem;
    assign o = mem[0];
  end
endmodule
module top (input logic [1:0] p, output logic [15:0] o);
  m #(.D(4), .T(logic [15:0])) u (.p(p), .o(o));
endmodule
