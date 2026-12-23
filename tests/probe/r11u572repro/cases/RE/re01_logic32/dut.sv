// § realParamReuseKeepsSize572: a real localparam read whole onto 32 bits
module dut (output logic [31:0] o);
  localparam real R = 1.5;
  assign o = R;
endmodule
