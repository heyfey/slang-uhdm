interface cfg_if #(parameter int A = 3, parameter int B = 3);
  localparam bit EQ = (A === B);
  logic v;
  assign v = EQ;
endinterface
module dut (output logic o);
  cfg_if #(.A(4), .B(4)) c ();
  assign o = c.v;
endmodule
