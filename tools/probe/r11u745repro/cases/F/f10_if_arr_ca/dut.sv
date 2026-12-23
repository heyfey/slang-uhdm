module dut (output logic [5:0] q);
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } pa_t;
  localparam pa_t PA [2] = '{'{sel: 2'd0, addr: 4'd1}, '{sel: 2'd0, addr: 4'd3}};
  if (1) begin : g
    assign q = PA[1];
  end
endmodule
