module top #(parameter int EN = 1)(input logic [3:0] sv, output logic [7:0] q);
  typedef logic [7:0] by_t;
  if (EN) begin : g
    always_comb begin
      q = '0;
      for (int k = 0; k < 2; k++) q = q + by_t'(sv);
    end
  end
endmodule
