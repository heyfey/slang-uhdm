module ch1 (input logic di, output logic o);
  assign o = di;
endmodule
module top #(parameter D = 8, parameter K = 1) (input logic [D-1:0] d, output logic y);
  for (genvar n = 0; n < K; n++) begin : g
    ch1 u (.di(d[D-K]), .o(y));
  end
endmodule
