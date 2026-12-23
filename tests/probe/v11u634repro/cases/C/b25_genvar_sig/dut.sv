module top #(parameter int EN = 1)(input logic [3:0] sv, output logic [7:0] q);
  if (EN) begin : g
    logic [3:0] gs;
    assign gs = sv;
    always_comb begin
      q = '0;
      for (int k = 0; k < 2; k++) q = q + 8'(gs);
    end
  end
endmodule
