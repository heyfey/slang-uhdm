package p;
  typedef struct packed { int unsigned AW; } cfg_t;
endpackage
module leaf (input logic [3:0] a, output logic [3:0] b);
  localparam p::cfg_t Cfg = '{AW: 4};
  typedef struct packed {
    logic [Cfg.AW-1:0] x;
  } r_t;
  if ($bits(r_t) == 4) begin : g
    assign b = a;
  end
endmodule
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf u (.a(a), .b(b));
endmodule
