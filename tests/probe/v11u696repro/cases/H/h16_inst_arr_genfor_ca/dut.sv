module leaf (input logic [3:0] d, output logic [3:0] o);
  assign o = d;
endmodule
module top (input logic [3:0] d [3], output logic y [3]);
  leaf u [3] (.d(d), .o());
  for (genvar i = 0; i < 3; ++i) begin : g
    assign y[i] = u[i].o[0];
  end
endmodule
