module top (output logic [31:0] o);
  if ($bits(struct packed { logic [3:0] a; logic b; }) > 3) begin : g
    assign o = 1;
  end
endmodule
