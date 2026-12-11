module top #(parameter int N = 4)(input logic [7:0] a, output logic [3:0] y, output logic [3:0] z, output logic [3:0] w);
  if (1) begin : g
    assign y = (N)'(a);
  end
  for (genvar i = 0; i < 1; i++) begin : h
    assign z = (N)'(a + 8'd1);
  end
  assign w = (N)'(a);
endmodule
