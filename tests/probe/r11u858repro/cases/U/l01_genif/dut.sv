module top #(parameter P = 1) (input logic a, input logic c, input logic [3:0] v, output logic b);
  if (P == 1) begin : g
    foo u1(.x(a), .y(b));
  end
endmodule
