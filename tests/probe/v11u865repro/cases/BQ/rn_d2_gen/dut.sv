module top(output logic [7:0] o);
  parameter N = 4;
  localparam [N-1:0] P = 'd2;
  if (1) begin : g
    logic [P:0] q;
  end
endmodule
