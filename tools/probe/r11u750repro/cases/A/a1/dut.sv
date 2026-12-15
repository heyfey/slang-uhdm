module top(input logic [7:0] a, output logic [7:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam int A = i * 2;
    assign o[i] = a[A];
  end
endmodule
