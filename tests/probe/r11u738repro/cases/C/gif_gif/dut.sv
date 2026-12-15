module leaf #(parameter bit U = 0) (output logic o);
  if (U) begin : g_on
    assign o = 1'b1;
  end else begin : g_off
    assign o = 1'b0;
  end
endmodule
module mid #(parameter int unsigned C = 10) (output logic [3:0] o);
  if (C > 2) begin : g_if
    leaf #(.U(C == 10)) l0 (.o(o));
  end
endmodule
module dut (output logic [3:0] o);
  mid m (.o(o));
endmodule
