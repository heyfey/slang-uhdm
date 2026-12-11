interface tys; endinterface
module rt #(parameter int K = 1) (tys types, input logic r, output logic o);
  assign o = r;
endmodule
module dut #(parameter N = 1) (input logic r, output logic o);
  tys t();
  if (N > 0) begin : g
    rt #(.K(2)) u (t, r, o);
  end
endmodule
