module dut #(parameter int A = 3, parameter int B = 3) (output logic o);
  localparam bit EQ = (A === B);
  if (EQ) begin : g_eq
    assign o = 1'b1;
  end else begin : g_ne
    assign o = 1'b0;
  end
endmodule
