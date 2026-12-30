module top(output logic [7:0] o);
  if (1) begin : g
    logic [7:0] v = 'b101;
    assign o = v;
  end
endmodule
