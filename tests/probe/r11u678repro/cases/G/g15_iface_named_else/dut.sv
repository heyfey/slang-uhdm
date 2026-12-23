interface I (input logic a);
  logic r;
  if (0) begin : t_e1_if
    assign r = 1'b0;
  end else begin : t_e1
    if (1) begin : t_e1_c
      assign r = a;
    end
  end
endinterface
module top (input logic a, output logic r);
  I u (a);
  assign r = u.r;
endmodule
