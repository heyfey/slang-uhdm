module top #(parameter int EN = 1)(input logic [3:0] sv, output logic [7:0] q);
  if (EN) begin : g
    initial forever @(sv) q = 8'(sv);
  end
endmodule
