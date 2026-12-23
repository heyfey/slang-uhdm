module top #(parameter int EN = 1)(input logic [3:0] sv, output logic [7:0] q);
  localparam int WP = 8;
  if (EN) begin : g
    always_comb begin
      q = '0;
      for (int k = 0; k < 2; k++) q = q + WP'(sv);
    end
  end
endmodule
