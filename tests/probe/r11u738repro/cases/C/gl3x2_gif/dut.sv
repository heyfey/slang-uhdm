module leaf #(parameter bit U = 0) (output logic o);
  if (U) begin : g_on
    assign o = 1'b1;
  end else begin : g_off
    assign o = 1'b0;
  end
endmodule
module mid #(parameter int unsigned B = 8) (output logic [3:0] o);
  for (genvar i = 0; i < 3; i++) begin : gen_c
    localparam int C = i + B;
    leaf #(.U(C == 10)) l0 (.o());
    leaf #(.U(C == 10)) l1 (.o());
  end
  assign o = '0;
endmodule
module dut (output logic [3:0] o);
  mid m (.o(o));
endmodule
