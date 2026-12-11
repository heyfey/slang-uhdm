module top (input logic a, output logic [1:0] r);
  for (genvar k = 0; k < 2; k++) begin : t_l
    if (0) begin : t_l_dec
      assign r[k] = 1'b0;
    end else begin : t_l_enc
      if (1) begin : t_l_d64
        assign r[k] = a;
      end
    end
  end
endmodule
