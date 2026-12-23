module top #(parameter int EN = 1)(input logic [3:0] sv, output logic [7:0] q);
  if (EN) begin : g
    always_comb begin
      q = '0;
      repeat (2) q = q + 8'(sv);
    end
  end
endmodule
