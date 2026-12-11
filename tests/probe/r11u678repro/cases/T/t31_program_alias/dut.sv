program prg (input logic [7:0] a);
  typedef struct packed {
    logic [7:0] x;
  } struct_t;
  typedef struct_t a_t;
  a_t c;
  assign c = a;
endprogram
module dut (input logic [7:0] a);
  prg p (a);
endmodule
