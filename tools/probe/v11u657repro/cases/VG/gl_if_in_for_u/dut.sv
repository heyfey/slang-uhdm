package cfg_pkg;
  typedef struct packed { logic [3:0] lo; logic [2:0] hi; } pair_s;
  typedef pair_s word_t;
endpackage

module dut (input logic [6:0] d, output logic [6:0] q);
  for (genvar a = 0; a < 3; a++) begin : lp
    if (a != 1) begin : sel
      logic [$bits(cfg_pkg::word_t)-'d1:0] v;
      assign v = d;
    end
  end
  assign q = lp[0].sel.v;
endmodule
