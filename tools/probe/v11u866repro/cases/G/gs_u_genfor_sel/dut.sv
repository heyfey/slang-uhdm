module top(input logic a, input logic [3:0] v, output logic b);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam GL = i + 1;
    foo u1(.x(v[GL]));
  end
endmodule
