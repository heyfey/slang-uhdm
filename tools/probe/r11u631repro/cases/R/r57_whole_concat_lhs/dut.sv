module dut(output logic [1:0] o);
  localparam real Q = 1.0;
  assign {o[1], o[0]} = Q ? 2'b10 : 2'b01;
endmodule
