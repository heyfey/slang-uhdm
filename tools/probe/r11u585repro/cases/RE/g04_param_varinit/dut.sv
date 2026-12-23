module dut (output logic [7:0] o);
  localparam real R = 1.25;
  logic [7:0] v = R;
  assign o = v;
endmodule
