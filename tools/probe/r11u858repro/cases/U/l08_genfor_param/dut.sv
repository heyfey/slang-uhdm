module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  for (genvar i = 0; i < 3; i++) begin : g
    foo #(.W(i)) u1(.x(v[i]), .y(b));
  end
endmodule
