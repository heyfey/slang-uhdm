module dut (output logic [63:0] o);
  if (1) begin : blk
    assign o = 4'd1 << 3;
  end
endmodule
