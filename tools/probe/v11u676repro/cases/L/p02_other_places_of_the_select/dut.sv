module ch (input logic [3:0] i, output logic [3:0] o);
  localparam [10:0] r = 11'b10110011101;
  assign o = i ^ r[7:4];
endmodule
module top (input logic [3:0] x, output logic [3:0] o [5], output logic [7:0] w);
  localparam [10:0] r = 11'b10110011101;
  wire [3:0] n = r[7:4];
  logic [3:0] v;
  always_comb v = r[7 -: 4];
  ch u (.i(r[4 +: 4]), .o(o[0]));
  assign o[1] = n;
  assign o[2] = v;
  assign o[3] = x ^ r[3:0];
  assign o[4] = x[0] ? r[7:4] : r[3:0];
  assign w = {r[7:4], r[3:0]};
  if (1) begin : g
    logic [3:0] gv;
    assign gv = r[10 -: 4];
  end
endmodule
