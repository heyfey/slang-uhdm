module dut (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    wire [7:0] gl;
    assign gl = a;
    wire [7:0] w = {a[3:0], gl[3:0]};
    assign o = w;
  end
endmodule
