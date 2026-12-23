module dut(input logic [7:0] a, output logic [7:0] y);
  localparam logic P = 1'b1;
  assign y = '{7: a[0], default: P};
endmodule
