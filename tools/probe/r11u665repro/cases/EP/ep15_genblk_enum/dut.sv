module dut (output logic [3:0] o);
  localparam S = 2;
  if (1) begin : g
    typedef enum logic [3:0] { C = S, D } e_t;
    assign o = C;
  end
endmodule
