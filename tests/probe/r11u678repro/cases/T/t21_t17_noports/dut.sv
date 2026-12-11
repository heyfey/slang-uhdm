module dut;
  typedef struct packed {
    logic [7:0] x;
  } struct_t;
  typedef struct_t a_t;
  a_t c;
  logic [7:0] y;
  assign y = c;
endmodule
