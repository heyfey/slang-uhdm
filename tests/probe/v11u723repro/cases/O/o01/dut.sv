module dut (input logic s, output logic [3:0] o);
  typedef struct packed { logic a; logic [2:0] off; } info_t;
  localparam info_t [1:0] Info = '{'{a: 1'b1, off: 3'd3}, '{a: 1'b0, off: 3'd2}};
  assign o = Info[s];
endmodule
