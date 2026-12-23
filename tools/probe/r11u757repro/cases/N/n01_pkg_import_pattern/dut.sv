package pk;
  typedef struct packed {
    logic       a;
    logic       b;
    logic [4:0] c;
  } s_t;
  localparam s_t P = '{b: 1'b1, a: 1'b0, c: 5'd03};
endpackage
package pk2;
  import pk::*;
  parameter int Q = 1;
endpackage
module top (output logic [6:0] o);
  assign o = pk2::Q;
endmodule
