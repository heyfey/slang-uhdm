module top #(parameter int EN = 1)(input logic [3:0] sv, output logic [7:0] q);
  if (EN) begin : g
    initial for (int k = 0; k < 2; k++) q = 8'(sv);
  end
endmodule
