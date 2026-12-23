// v11u550 W/wa11_gen_cond
module dut(output logic [63:0] o);
  localparam int unsigned BS = 512;
  if (64'(BS) == 512) begin : g
    assign o = 64'(BS);
  end else begin : h
    assign o = '0;
  end
endmodule
