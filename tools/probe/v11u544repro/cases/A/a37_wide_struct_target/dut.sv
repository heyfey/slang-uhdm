module dut (output logic [7:0] o);
  typedef struct packed {logic [99:0] a; logic [7:0] b; logic [7:0] c;} ws_t;
  ws_t s;
  assign s = '{1, 2, 3};
  assign o = s.c;
endmodule
