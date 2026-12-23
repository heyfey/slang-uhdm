module dut #(parameter int P = 1) (output logic [63:0] o);
  logic [31:0] lv;
  if (1) begin : g
    assign lv = (P != 0) ? 8'd5 : '0;
  end
  assign o = 64'(lv);
endmodule
