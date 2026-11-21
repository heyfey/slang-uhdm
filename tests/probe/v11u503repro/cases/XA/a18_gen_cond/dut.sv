module top(output logic o);
  localparam A = 6, B = 5;
  if ((A ^ B) == 3) begin : g
    assign o = 1'b1;
  end else begin : h
    assign o = 1'b0;
  end
endmodule
