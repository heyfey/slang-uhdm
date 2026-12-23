module child (input logic [3:0][1:0][2:0] mi, output logic [7:0] q);
  if (1) begin : g
    localparam int N = 2;
    logic [1:0] sel;
    assign sel = 2'd1;
    for (genvar j = 0; j < 8; j++) begin : h
      assign q[j] = mi[sel + j / N][j % N][0];
    end
  end
endmodule
module top (input logic [3:0][1:0][2:0] mi, output logic [7:0] q);
  child c (.mi(mi), .q(q));
endmodule
