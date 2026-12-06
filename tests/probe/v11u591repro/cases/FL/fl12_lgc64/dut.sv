module dut(output logic o);
  localparam real P = 1.0e10;
  logic [63:0] a;
  assign a = P;
  assign o = 1'b0;
endmodule
