module top (output logic [7:0] o);
  logic [11:0] w;
  if (1) begin : g
    logic [5:0] w;
    assign o = $bits(w);
  end
  assign w = '0;
endmodule
