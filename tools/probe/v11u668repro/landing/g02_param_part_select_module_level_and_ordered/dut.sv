module child(input logic [1:0] a, output logic y);
  assign y = ^a;
endmodule
module top #(parameter logic [7:0] P = 8'hA6)(output logic y, output logic z, output logic w);
  localparam logic [3:0] LP = 4'h9;
  child u0(.a(P[2:1]), .y(y));
  child u1(LP[3:2], z);
  if (1) begin : g
    child u(.a(P[7:6]), .y(w));
  end
endmodule
