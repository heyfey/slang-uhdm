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
module top(input logic [7:0] a, output logic [7:0] o0, output logic [7:0] o1);
  ch c0(.a(a), .o(o0));
  ch c1(.a(a), .o(o1));
endmodule
