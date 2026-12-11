module dut (input logic [7:0] a, output logic [2:0][7:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    wire [7:0] gl;
    assign gl = a;
    wire [7:0] w = gl ^ 8'h1;
    assign o[i] = w;
  end
endmodule
