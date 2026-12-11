package pk;
  parameter int PW = 4;
endpackage
module top #(parameter int N = 4)(input logic [7:0] a, output logic [3:0] y, output logic [4:0] z, output logic [3:0] w, output logic [3:0] v);
  if (1) begin : g
    localparam int LN = 4;
    assign y = N'(a);
    assign z = (N + 1)'(a);
    assign w = (pk::PW)'(a);
    assign v = (LN)'(a);
  end
endmodule
