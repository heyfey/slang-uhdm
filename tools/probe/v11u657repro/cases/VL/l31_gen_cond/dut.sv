package cfg_pkg;
  typedef struct packed { logic [3:0] lo; logic [2:0] hi; } pair_s;
  typedef pair_s word_t;
endpackage

module dut (input logic [6:0] d, output logic [6:0] q);
  if ($bits(cfg_pkg::word_t) == 7) begin : g_on
    assign q = d;
  end else begin : g_off
    assign q = '0;
  end
endmodule
