module dut (output logic [3:0] q);
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } pa_t;
  localparam pa_t P = '{sel: 2'd0, addr: 4'd2};
  for (genvar k = 0; k < 4; k++) begin : g
    localparam pa_t C = '{sel: 2'd0, addr: k};
    if (C == P) begin : hit assign q[k] = 1; end else begin : miss assign q[k] = 0; end
  end
endmodule
