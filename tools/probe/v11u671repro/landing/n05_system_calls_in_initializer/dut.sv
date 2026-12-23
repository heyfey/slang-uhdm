module top #(parameter int P = 9) (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    wire [7:0] gl;
    assign gl = a;
    wire [7:0] w0 = gl ^ $bits(a);
    wire [7:0] w1 = gl + $clog2(P);
    wire signed [7:0] w2 = $signed(gl);
    wire [7:0] w3 = $unsigned(a) ^ gl;
    assign o = w0 ^ w1 ^ w2 ^ w3;
  end
endmodule
