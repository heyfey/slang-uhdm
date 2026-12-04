// v11u572 § realParamReuseKeepsSize572: attack case
module dut (output logic [31:0] o);
  if (1) begin : g
    localparam real R = 1.5;
    assign o = R;
  end
endmodule
