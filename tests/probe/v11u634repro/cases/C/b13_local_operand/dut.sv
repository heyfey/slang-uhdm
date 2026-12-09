module top #(parameter int EN = 1)(input logic [3:0] sv, output logic [7:0] q);
  if (EN) begin : g
    always_comb begin
      logic [3:0] lv;
      lv = sv; q = '0;
      for (int k = 0; k < 2; k++) q = q + 8'(lv);
    end
  end
endmodule
