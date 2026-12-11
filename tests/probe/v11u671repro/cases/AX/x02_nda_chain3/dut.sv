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
module m2(input logic [7:0] a, output logic [7:0] o);
  ch c(.a(a), .o(o));
endmodule
module m3(input logic [7:0] a, output logic [7:0] o);
  m2 c(.a(a), .o(o));
endmodule
module top(input logic [7:0] a, output logic [7:0] o);
  m3 c(.a(a), .o(o));
endmodule
