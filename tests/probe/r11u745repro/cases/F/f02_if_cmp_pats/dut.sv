module dut (output logic q);
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } pa_t;
  localparam pa_t P = '{sel: 2'd0, addr: 4'd2};
  if (1) begin : g
    localparam pa_t C = '{sel: 2'd0, addr: 4'd2};
    if (C == P) begin : hit assign q = 1; end else begin : miss assign q = 0; end
  end
endmodule
