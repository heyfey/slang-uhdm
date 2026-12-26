module top(output logic [31:0] o [3]);
  localparam [10:0] p = 1 << 5;
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = p;
  end
endmodule
