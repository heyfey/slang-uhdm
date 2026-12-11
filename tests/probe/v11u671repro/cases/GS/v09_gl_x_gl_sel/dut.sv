module dut (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    wire [7:0] gl;
    assign gl = a;
    wire [7:0] w = gl[3:0] ^ gl[7:4];
    assign o = w;
  end
endmodule
