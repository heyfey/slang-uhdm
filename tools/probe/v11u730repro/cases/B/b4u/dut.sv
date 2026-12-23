package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } unit_type_t;
  typedef unit_type_t [0:1] row_t;
  localparam row_t P = '{PARALLEL, DISABLED};
endpackage
module dut import pack::*; (output logic [3:0] o);
  assign o = P;
endmodule
