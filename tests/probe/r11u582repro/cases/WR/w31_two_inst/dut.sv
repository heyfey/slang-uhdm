module child (output logic [31:0] o);
  localparam real R = 2.0;
  assign o = R;
endmodule
module dut (output logic [31:0] o, output logic [31:0] p);
  child u1 (.o(o));
  child u2 (.o(p));
endmodule
