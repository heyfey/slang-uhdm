module top (output logic [7:0] o);
  localparam int A = $bits(struct packed {
    logic [7:0] x;
    logic       y;
  });
  assign o = A;
endmodule
