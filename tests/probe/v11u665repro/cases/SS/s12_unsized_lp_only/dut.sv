module dut (input logic [31:0] a, output logic [31:0] p);
  localparam U = 'd8;
  assign p = {<<U{a}};
endmodule
