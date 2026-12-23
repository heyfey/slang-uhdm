module top(input logic [7:0] a, output logic [7:0] o [2]);
  logic [7:0] m;
  assign m = ~a;
  for (genvar i = 0; i < 2; i++) begin : g
    wire [7:0] gl;
    assign gl = a;
    wire [7:0] w = gl ^ m;
    wire [7:0] x = a + i;
    assign o[i] = w ^ x;
  end
endmodule
