module top(input logic b, output logic [7:0] o [3]);
  localparam logic [7:0] A = 8'hA0;
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = $unsigned(A + b);
  end
endmodule
