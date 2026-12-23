// v11u550 W/wa04_param_override
module sub #(parameter int unsigned P = 7, parameter bit [63:0] Q = 64'(P)) (output logic [63:0] o);
  assign o = Q;
endmodule
module dut(output logic [63:0] o);
  sub #(.P(1000)) u(.o(o));
endmodule
