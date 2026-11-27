// v11u550 W/wa05_port_actual
module sub #(parameter bit [63:0] Q = 0) (input logic [63:0] a, output logic [63:0] o);
  assign o = a + Q;
endmodule
module dut(output logic [63:0] o);
  localparam int unsigned X = 4096;
  sub #(.Q(64'(X))) u(.a(64'(X)), .o(o));
endmodule
