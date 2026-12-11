interface tys; endinterface
module rt #(parameter int K = 1) (tys types, input logic r, output logic o);
  assign o = r;
endmodule
module dut (input logic r, output logic [2:0] o);
  tys t();
  for (genvar i = 0; i < 3; i++) begin : g
    rt #(.K(2)) u (t, r, o[i]);
  end
endmodule
