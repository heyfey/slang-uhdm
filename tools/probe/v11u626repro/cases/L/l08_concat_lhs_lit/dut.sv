module dut(output logic [7:0] o);
  if (1) begin : gb
    logic [3:0] q1, q2;
    assign {q1, q2} = 1'b1 ? 8'd5 : 8'd6;
  end
endmodule
