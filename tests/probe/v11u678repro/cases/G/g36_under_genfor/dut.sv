module top #(parameter B = 1)(input logic i, output logic [2:0] o);
  for (genvar n = 0; n < 3; n++) begin : gl
    if (n == 7) begin : ga
      assign o[n] = 1'b0;
    end else begin : gb
      if (B) begin : t
        assign o[n] = i;
      end
      wire s;
      assign s = i;
    end
  end
endmodule
