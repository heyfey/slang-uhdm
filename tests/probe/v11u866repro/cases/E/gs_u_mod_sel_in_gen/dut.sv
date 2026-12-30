module top(input logic a, input logic [3:0] v, output logic b);
  localparam ML = 2;
  if (1) begin : g
    foo u1(.x(v[ML]));
  end
endmodule
