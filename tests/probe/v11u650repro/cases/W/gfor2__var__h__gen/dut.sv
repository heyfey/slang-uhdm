module dut (output logic [7:0] w);
  for (genvar i = 0; i < 2; i++) begin : g
      typedef enum logic [3:0] { NOP = 'h1, LD = 'h3, ST } op_t;
      logic [7:0] x [LD];
  end
  assign w = 8'h0;
endmodule
