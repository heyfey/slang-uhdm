package cfg_pkg;
  typedef struct packed { logic [3:0] lo; logic [2:0] hi; } pair_s;
  typedef pair_s word_t;
endpackage

module dut (input logic [6:0] d, output logic [6:0] q);
  for (genvar a = 0; a < 2; a++) begin : outer
    for (genvar b = 0; b < 2; b++) begin : inner
      logic [$bits(cfg_pkg::word_t)-4'd1:0] v;
      assign v = d;
    end
  end
  assign q = outer[1].inner[1].v;
endmodule
