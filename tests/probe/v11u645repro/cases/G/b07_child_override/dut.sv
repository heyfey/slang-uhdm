module child #(parameter int W = 1, parameter int E = 2) (input logic [1:0][4:1][3:0] m, output logic [1:0][2:1][3:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i][E:W] = m[i][2:1];
  end
endmodule
module top (input logic [1:0][4:1][3:0] m, output logic [1:0][2:1][3:0] o);
  child #(.W(1), .E(2)) u(.m(m), .o(o));
endmodule
