parameter int unsigned UT = 3;
parameter int unsigned RB = 4;
parameter int unsigned HI = 9;
parameter int unsigned LO = 2;
module top(input logic a, input logic [15:0] w, output logic [15:0] y, output logic [8:0] z, output logic [8:0] q);
  if (0) begin : g
    assign z = 0;
  end else begin : e
    assign z = {a, w[UT +: 4]};
  end
endmodule
