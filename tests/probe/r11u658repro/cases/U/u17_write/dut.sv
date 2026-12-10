module dut(input logic [3:0] c, output logic [7:0] o);
  typedef union packed {logic [3:0] a; logic [3:0] b;} u_t;
  u_t evt [3];
  always_comb begin
    for (int k = 0; k < 3; k++) evt[k] = '0;
    evt[1].a = c;
  end
  assign o = evt[1];
endmodule
