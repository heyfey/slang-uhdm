module dut (output logic [7:0] w);
  typedef enum logic [3:0] { NOP = 'h1, LD = 'h3, ST } op_t;
  for (genvar i = 0; i < 2; i++) begin : g
      logic [7:0] x [LD];
  end
  assign w = 8'h0;
endmodule
