module top(input logic b, output logic [7:0] o);
  localparam [7:0] A = 8'hA0;
  if (1) begin : g
    assign o = A;
  end
endmodule
