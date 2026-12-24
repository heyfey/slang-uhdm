module dut (output logic o);
  if (1) begin : blk
    logic [63:0] w;
    assign w[6:0] = 4'd1 << 3;
  end
endmodule
