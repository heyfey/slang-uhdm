module dut (output logic o);
  if (1) begin : blk
    logic [31:0] w;
    assign w = 4'd1 << 3;
  end
endmodule
