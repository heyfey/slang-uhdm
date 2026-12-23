module ch(input logic [7:0] a, output logic [7:0] o);
  logic [7:0] m;
  assign m = ~a;
  if (1) begin : g
    wire [7:0] gl;
    assign gl = a;
    wire [7:0] w = gl ^ m ^ gl ^ a;
    assign o = w;
  end
endmodule
module top(input logic [7:0] a, output logic [7:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : f
    ch c(.a(a), .o(o[i]));
  end
endmodule
