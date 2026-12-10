package cfg_pkg;
  typedef struct packed { logic [3:0] lo; logic [2:0] hi; } pair_s;
  typedef pair_s word_t;
endpackage

module dut (input logic [6:0] d, output logic [6:0] q);
  localparam int MODE = 2;
  case (MODE)
    1: begin : c1 assign q = '0; end
    default: begin : cd
      logic [$bits(cfg_pkg::word_t)-4'd1:0] v;
      assign v = d;
      assign q = v;
    end
  endcase
endmodule
