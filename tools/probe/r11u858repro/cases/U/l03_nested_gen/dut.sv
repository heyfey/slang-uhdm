module top #(parameter P = 1) (input logic a, input logic c, input logic [3:0] v, output logic b);
  if (P == 1) begin : g
    for (genvar i = 0; i < 2; i++) begin : h
      foo u1(.x(v[i]), .y(b));
    end
  end
endmodule
