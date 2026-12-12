module src (output logic [1:0] o);
  assign o = 2'b10;
endmodule
module dut (output logic [3:0] oid);
  typedef struct packed { logic [3:0] id; logic v; } s_t;
  s_t r;
  localparam int unsigned IdxWidth = 2;
  src us (.o(r.id[IdxWidth-1:0]));
  assign r.id[3:2] = 2'b00;
  assign r.v = 1'b0;
  assign oid = r.id;
endmodule
