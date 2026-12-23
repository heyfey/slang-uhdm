// § realParamReuseKeepsSize572: onto 8 bits
module dut (output logic [7:0] o);
  localparam real R = 0.25;
  assign o = R;
endmodule
