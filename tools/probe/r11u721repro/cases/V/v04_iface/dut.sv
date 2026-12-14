interface bus_if;
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  localparam pair_t [1:0] PKD = '{'{x: 4'd9, y: 4'd10}, '{x: 4'd11, y: 4'd12}};
  logic [3:0] d;
endinterface
module dut (output logic [3:0] y);
  bus_if b ();
  assign b.d = 4'd3;
  assign y = b.d;
endmodule
