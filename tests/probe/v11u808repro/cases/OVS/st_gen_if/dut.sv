module top(output logic [3:0] o);
  if (2'b11 + 2'b01 == 0) begin : g
    assign o = 1;
  end else begin : h
    assign o = 2;
  end
endmodule
