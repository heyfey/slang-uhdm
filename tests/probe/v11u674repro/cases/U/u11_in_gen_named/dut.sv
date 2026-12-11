interface J #(parameter int W = 4) (input logic [3:0] x, input logic [3:0] z);
  logic [3:0] d;
  assign d = x ^ z;
endinterface
module top (input logic [3:0] w, input logic [3:0] v, output logic [3:0] y [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    J j[2] (.x(w), .z(v));
    assign y[i] = j[0].d;
  end
endmodule
