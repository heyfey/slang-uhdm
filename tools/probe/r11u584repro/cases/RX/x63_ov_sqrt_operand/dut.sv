module sub #(parameter real A = 1.0) (output logic [31:0] o);
  localparam real R = A * 2.0;
  assign o = 0;
endmodule
module dut (output logic [31:0] o);
  sub #(.A($sqrt(4.0))) u (.o(o));
endmodule
