localparam int LO = 2;
parameter logic [3:0] HI = 4'd9;
parameter UT = 3;
module top(input logic a, input logic [15:0] w, output logic [8:0] y, output logic [4:0] z, output logic [4:0] q);
  if (1) begin : g
    assign y = {a, w[HI:LO]};
    assign z = {a, w[UT +: 4]};
    assign q = {a, w[LO + UT -: 4]};
  end
endmodule
