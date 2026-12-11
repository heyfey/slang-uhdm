module dut (input logic [31:0] a, output logic [31:0] o, output logic [31:0] p);
  localparam W = 8;
  assign o = {<<W{a}};
  assign p = {>>W{a}};
endmodule
