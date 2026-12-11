module dut (output logic [3:0] o);
  localparam logic [3:0] S = 4'd2;
  typedef enum logic [3:0] { C = S, D } e_t;
  assign o = C;
endmodule
