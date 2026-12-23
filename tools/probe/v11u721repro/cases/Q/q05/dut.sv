package pk;
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pk_t;
endpackage
module dut import pk::*; (input logic i, output logic [3:0] y);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pk_t;
  localparam pk_t PKD [1:0] = '{'{x: 4'd9, y: 4'd10}, '{x: 4'd11, y: 4'd12}};
  assign y = 4'(PKD[i]);
endmodule
