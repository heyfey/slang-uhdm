module dut (input logic [4:0] d, output logic o);
  typedef enum int { EA = 2, EB = 5 } e_t;
  logic [EB-1:0] s;
  assign s = d;
  always_comb begin
    o = 1'b0;
    foreach (s[i]) o |= s[i];
  end
endmodule
