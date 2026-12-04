// residue: a real whose value is whole (215.0) is golden UINT:215 size 32 (another rule)
module dut (output logic [31:0] o);
  localparam real R = 2.15e2;
  assign o = R;
endmodule
