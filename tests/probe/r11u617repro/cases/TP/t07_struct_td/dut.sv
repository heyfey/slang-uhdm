module child #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module dut (output logic [31:0] w);
  localparam int TW = 44;
  typedef struct packed { logic v; logic [TW-1:0] tag; } ent_t;
  child #(.T(ent_t)) c (.w(w));
endmodule
