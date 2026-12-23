module top(input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    localparam int A = 3;
    assign o[0] = a[A];
  end
endmodule
