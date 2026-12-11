module dut (output logic [3:0] o [3]);
  localparam S = 2;
  typedef enum logic [3:0] { C = S, D } e_t;
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = C;
  end
endmodule
