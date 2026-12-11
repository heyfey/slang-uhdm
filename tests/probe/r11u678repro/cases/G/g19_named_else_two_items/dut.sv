module top (input logic a, output logic r, output logic s);
  if (0) begin : t_e2_if
    assign r = 1'b0;
  end else begin : t_e2
    if (1) begin : t_e2_c1
      assign r = a;
    end
    if (1) begin : t_e2_c2
      assign s = a;
    end
  end
endmodule
