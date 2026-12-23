module dut(input logic [7:0] a, output logic [7:0] y);
  typedef logic [7:0] v_t;
  v_t v;
  assign v = '{7: a[0], default: a[1]};
  assign y = v;
endmodule
