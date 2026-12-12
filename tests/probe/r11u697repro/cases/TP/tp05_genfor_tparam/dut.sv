module m #(parameter int D = 0, parameter type T = logic) (input logic [1:0] p, output T o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    T [D-1:0] mem;
    logic [1:0] q;
    assign q = p;
    assign o[i] = mem[q];
  end
endmodule
module top (input logic [1:0] p, output logic [15:0] o [2]);
  m #(.D(4), .T(logic [15:0])) u (.p(p), .o(o));
endmodule
