// v11u572 § realParamReuseKeepsSize572: attack case
module dut (output logic [31:0] o1, output logic [7:0] o2);
  localparam real R = 1.5;
  localparam logic [15:0] P = 16'h1234;
  assign o1 = R;
  assign o2 = P;
endmodule
