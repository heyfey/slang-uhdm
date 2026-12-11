module dut (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    wire [7:0] gl;
    assign gl = a;
    wire [7:0] w = (gl ^ a) ^ a;
    assign o = w;
  end
endmodule
