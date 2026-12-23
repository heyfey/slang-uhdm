module dut (input logic [3:0] a, output logic [3:0] o);
  if ($bits(logic [3:0]) == 4) begin : g
    assign o = a;
  end else begin : h
    assign o = ~a;
  end
endmodule
